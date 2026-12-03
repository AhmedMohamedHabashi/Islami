import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/api/network_info.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/exceptions.dart';
import '../../domain/usecases/get_radios_use_case.dart';
import '../../domain/usecases/get_reciters_use_case.dart';
import 'radio_state.dart';

@injectable
class RadioCubit extends Cubit<RadioState> {
  final GetRecitersUseCase getRecitersUseCase;
  final GetRadiosUseCase getRadiosUseCase;
  final NetworkInfo networkInfo;
  final AudioPlayer _player = AudioPlayer();

  /// كود اللغة اللي بيتبعت للـ API ('ar' أو 'eng')
  String _apiLanguage = 'ar';

  RadioCubit(this.getRecitersUseCase, this.getRadiosUseCase, this.networkInfo)
    : super(const RadioState()) {
    _player.onPlayerComplete.listen((_) {
      if (!isClosed) emit(state.copyWith(clearPlaying: true));
    }, onError: (Object _) => _onPlayerError());
  }

  // ───────────── اللغة وتحميل البيانات ─────────────

  /// بتتنادى من الـ View بكود لغة التطبيق ('ar' أو 'en')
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

  // ───────────── التشغيل ─────────────

  /// المفتاح: radio_<id> للراديو، reciter_<id> للقارئ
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

  /// زر التشغيل: تشغيل من الأول / إيقاف مؤقت / استكمال
  Future<void> togglePlay(String key) async {
    final isLive = key.startsWith('radio_');

    // نفس الكارت الحالي
    if (state.playingKey == key) {
      if (state.isPlaying) {
        // إيقاف مؤقت: الراديو يقطع الاتصال، والسورة توقف مؤقتًا
        if (isLive) {
          await _player.stop();
        } else {
          await _player.pause();
        }
        if (isClosed) return;
        emit(state.copyWith(isPlaying: false));
      } else if (isLive) {
        // الراديو يرجع للبث الحالي
        final url = _resolveUrl(key);
        if (url == null) return;
        await _startPlayback(key, url);
      } else {
        // السورة تكمّل من نفس المكان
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

    // كارت جديد: ابدأ من الأول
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

    await _player.stop();
    if (isClosed) return;
    emit(state.copyWith(clearPlaying: true));
  }

  Future<void> _startPlayback(String key, String url) async {
    // نتأكد من النت الأول عشان الرسالة تظهر فورًا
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

  Future<void> _onPlaybackFailed(String key) async {
    // لو المستخدم انتقل لكارت تاني قبل ما الخطأ يوصل، تجاهله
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

  /// زر الصوت: كتم / إلغاء كتم
  Future<void> toggleMute(String key) async {
    final muted = {...state.mutedKeys};
    if (!muted.add(key)) muted.remove(key);

    if (key == state.playingKey) {
      await _player.setVolume(muted.contains(key) ? 0 : 1);
    }
    if (isClosed) return;
    emit(state.copyWith(mutedKeys: muted));
  }

  // ───────────── مساعدات ─────────────

  String _errorMessage(Object e) {
    if (e is NetworkException) return AppErrors.networkError;
    if (e is AppTimeoutException) return AppErrors.timeoutError;
    if (e is ServerException) return AppErrors.serverError;
    return AppErrors.unexpectedError;
  }

  @override
  Future<void> close() {
    _player.dispose();
    return super.close();
  }
}
