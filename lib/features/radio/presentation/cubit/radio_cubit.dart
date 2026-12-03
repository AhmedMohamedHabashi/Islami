import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/api/network_info.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/exceptions.dart';
import 'package:islami/core/services/audio_interruption_service.dart';
import '../../domain/usecases/get_radios_use_case.dart';
import '../../domain/usecases/get_reciters_use_case.dart';
import 'radio_state.dart';

@injectable
class RadioCubit extends Cubit<RadioState> {
  final GetRecitersUseCase getRecitersUseCase;
  final GetRadiosUseCase getRadiosUseCase;
  final NetworkInfo networkInfo;
  final AudioInterruptionService interruptions;
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<bool>? _interruptionSub;

  String _apiLanguage = 'ar';

  String? _interruptedKey;

  RadioCubit(
    this.getRecitersUseCase,
    this.getRadiosUseCase,
    this.networkInfo,
    this.interruptions,
  ) : super(const RadioState()) {
    _player.onPlayerComplete.listen((_) {
      if (!isClosed) emit(state.copyWith(clearPlaying: true));
    }, onError: (Object _) => _onPlayerError());
    _interruptionSub = interruptions.stream.listen(_onInterruptionChanged);
  }

  void updateLanguage(String languageCode) {
    final apiLanguage = languageCode == 'ar' ? 'ar' : 'eng';
    final alreadyLoaded = state.recitersStatus != LoadStatus.initial;
    if (apiLanguage == _apiLanguage && alreadyLoaded) return;

    _apiLanguage = apiLanguage;
    loadReciters();
    loadRadios();
  }

  Future<void> loadReciters() async {
    final language = _apiLanguage;
    emit(state.copyWith(recitersStatus: LoadStatus.loading));
    try {
      final reciters = await getRecitersUseCase(language);
      if (isClosed || language != _apiLanguage) return;
      emit(
        state.copyWith(recitersStatus: LoadStatus.success, reciters: reciters),
      );
    } catch (e) {
      if (isClosed || language != _apiLanguage) return;
      emit(
        state.copyWith(
          recitersStatus: LoadStatus.failure,
          recitersError: _errorMessage(e),
        ),
      );
    }
  }

  Future<void> loadRadios() async {
    final language = _apiLanguage;
    emit(state.copyWith(radiosStatus: LoadStatus.loading));
    try {
      final radios = await getRadiosUseCase(language);
      if (isClosed || language != _apiLanguage) return;
      emit(state.copyWith(radiosStatus: LoadStatus.success, radios: radios));
    } catch (e) {
      if (isClosed || language != _apiLanguage) return;
      emit(
        state.copyWith(
          radiosStatus: LoadStatus.failure,
          radiosError: _errorMessage(e),
        ),
      );
    }
  }

  void changeTab(int index) {
    if (index == state.selectedTabIndex) return;
    emit(state.copyWith(selectedTabIndex: index));
  }

  String? _resolveUrl(String key) {
    if (key.startsWith('radio_')) {
      final id = int.tryParse(key.substring('radio_'.length));
      return state.radios.where((r) => r.id == id).firstOrNull?.url;
    }

    if (key.startsWith('reciter_')) {
      final id = int.tryParse(key.substring('reciter_'.length));
      final reciter = state.reciters.where((r) => r.id == id).firstOrNull;
      if (reciter == null || reciter.moshaf.isEmpty) return null;

      final moshaf = reciter.moshaf.first;
      if (moshaf.surahList.isEmpty) return null;

      final surah = moshaf.surahList.first.toString().padLeft(3, '0');
      return '${moshaf.server}$surah.mp3';
    }

    return null;
  }

  Future<void> togglePlay(String key) async {
    if (interruptions.isInterrupted) return;

    final isLive = key.startsWith('radio_');

    if (state.playingKey == key) {
      if (state.isPlaying) {
        if (isLive) {
          await _player.stop();
        } else {
          await _player.pause();
        }
        if (isClosed) return;
        emit(state.copyWith(isPlaying: false));
      } else if (isLive) {
        final url = _resolveUrl(key);
        if (url == null) return;
        await _startPlayback(key, url);
      } else {
        try {
          await _player.resume();
          if (isClosed) return;
          emit(state.copyWith(isPlaying: true));
        } catch (_) {
          await _onPlaybackFailed(key);
        }
      }
      return;
    }

    final url = _resolveUrl(key);
    if (url == null) {
      emit(state.copyWith(playbackError: AppErrors.unexpectedError));
      return;
    }
    await _startPlayback(key, url);
  }

  /// زر الإيقاف: يوقف تمامًا، والتشغيل بعده يبدأ من الأول
  Future<void> stopPlayback(String key) async {
    if (state.playingKey != key) return;

    _interruptedKey = null;
    await _player.stop();
    if (isClosed) return;
    emit(state.copyWith(clearPlaying: true));
  }

  Future<void> _startPlayback(String key, String url) async {
    _interruptedKey = null;

    if (!await networkInfo.isConnected) {
      await _player.stop();
      if (isClosed) return;
      emit(
        state.copyWith(
          clearPlaying: true,
          playbackError: AppErrors.networkError,
        ),
      );
      return;
    }

    try {
      emit(state.copyWith(playingKey: key, isPlaying: true));
      await _player.stop();
      await _player.setVolume(state.mutedKeys.contains(key) ? 0 : 1);
      await _player.play(UrlSource(url)).timeout(const Duration(seconds: 15));
    } catch (_) {
      await _onPlaybackFailed(key);
    }
  }

  Future<void> _onInterruptionChanged(bool interrupted) async {
    if (interrupted) {
      final key = state.playingKey;
      if (key == null || !state.isPlaying) return;

      _interruptedKey = key;
      if (key.startsWith('radio_')) {
        await _player.stop();
      } else {
        await _player.pause();
      }
      if (isClosed) return;
      emit(state.copyWith(isPlaying: false));
      return;
    }

    final key = _interruptedKey;
    _interruptedKey = null;
    if (key == null || isClosed) return;

    if (state.playingKey != key || state.isPlaying) return;

    if (key.startsWith('radio_')) {
      final url = _resolveUrl(key);
      if (url == null) return;
      await _startPlayback(key, url);
    } else {
      try {
        await _player.resume();
        if (isClosed) return;
        emit(state.copyWith(isPlaying: true));
      } catch (_) {
        await _onPlaybackFailed(key);
      }
    }
  }

  Future<void> _onPlaybackFailed(String key) async {
    if (isClosed || state.playingKey != key) return;

    await _player.stop();
    final offline = !await networkInfo.isConnected;
    if (isClosed) return;

    emit(
      state.copyWith(
        clearPlaying: true,
        playbackError: offline
            ? AppErrors.networkError
            : AppErrors.unexpectedError,
      ),
    );
  }

  void _onPlayerError() {
    final key = state.playingKey;
    if (key != null) _onPlaybackFailed(key);
  }

  void clearPlaybackError() {
    emit(state.copyWith(clearPlaybackError: true));
  }

  Future<void> toggleMute(String key) async {
    final muted = {...state.mutedKeys};
    if (!muted.add(key)) muted.remove(key);

    if (key == state.playingKey) {
      await _player.setVolume(muted.contains(key) ? 0 : 1);
    }
    if (isClosed) return;
    emit(state.copyWith(mutedKeys: muted));
  }

  String _errorMessage(Object e) {
    if (e is NetworkException) return AppErrors.networkError;
    if (e is AppTimeoutException) return AppErrors.timeoutError;
    if (e is ServerException) return AppErrors.serverError;
    return AppErrors.unexpectedError;
  }

  @override
  Future<void> close() {
    _interruptionSub?.cancel();
    _player.dispose();
    return super.close();
  }
}
