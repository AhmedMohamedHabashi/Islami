import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/failures.dart';
import 'package:islami/core/utils/functions/ayah_text_formatter.dart';
import 'package:islami/features/smart_quran/domain/entities/ayah.dart';
import 'package:islami/features/smart_quran/domain/entities/recitation_report.dart';
import 'package:islami/features/smart_quran/domain/repo/audio_recording_repository.dart';
import 'package:islami/features/smart_quran/domain/usecases/check_recitation_usecase.dart';
import 'package:islami/features/smart_quran/domain/usecases/get_ayah_audio_urls_usecase.dart';
import 'package:islami/features/smart_quran/domain/usecases/get_ayahs_usecase.dart';
import 'package:islami/features/smart_quran/presentation/cubit/recitation/recitation_audio_manager.dart';
import 'package:islami/features/smart_quran/presentation/cubit/recitation/recitation_processor.dart';
import 'package:islami/features/smart_quran/presentation/cubit/recitation/recitation_recording_manager.dart';
import 'package:islami/features/smart_quran/presentation/cubit/recitation/recitation_timer_manager.dart';

part 'recitation_state.dart';

@injectable
class RecitationCubit extends Cubit<RecitationState> {
  final GetAyahsUseCase getAyahsUseCase;
  final GetAyahAudioUrlsUseCase getAyahAudioUrlsUseCase;
  final AudioRecordingRepository audioRecordingRepository;
  final CheckRecitationUseCase checkRecitationUseCase;

  late final RecitationAudioManager _audioManager;
  late final RecitationRecordingManager _recordingManager;
  late final RecitationTimerManager _timerManager;
  late final RecitationProcessor _processor;

  int _totalWordCount = 0;

  RecitationCubit({
    required this.getAyahsUseCase,
    required this.getAyahAudioUrlsUseCase,
    required this.audioRecordingRepository,
    required this.checkRecitationUseCase,
  }) : super(const RecitationInitial()) {
    _audioManager = RecitationAudioManager();

    _recordingManager = RecitationRecordingManager(
      audioRecordingRepository: audioRecordingRepository,
    );

    _timerManager = RecitationTimerManager();

    _processor = RecitationProcessor();
  }

  // تشغيل أو إيقاف تلاوة الآيات.
  Future<void> toggleAyahAudio({
    required int surahNumber,
    required int startAyah,
    required int endAyah,
  }) async {
    if (_audioManager.isPlaying) {
      await _audioManager.stop();
      return;
    }

    if (isClosed ||
        state is! RecitationLoaded ||
        _recordingManager.isRecording) {
      return;
    }

    await _audioManager.toggle(
      getAudioUrls: () {
        return getAyahAudioUrlsUseCase(
          surahNumber: surahNumber,
          startAyah: startAyah,
          endAyah: endAyah,
        );
      },
    );
  }

  Future<void> stopAyahAudio() async {
    await _audioManager.stop();
  }

  Future<void> loadAyahs({
    required int surahNumber,
    required int startAyah,
    required int endAyah,
  }) async {
    if (_recordingManager.isRecording || _recordingManager.isStopping) {
      await stopListening();
    }
    await stopAyahAudio();

    if (isClosed) return;

    _recordingManager.reset();

    _timerManager.resetDuration();
    _timerManager.resetWordHighlight();

    _totalWordCount = 0;

    emit(const RecitationLoading());

    try {
      final ayahs = await getAyahsUseCase(
        surahNumber: surahNumber,
        startAyah: startAyah,
        endAyah: endAyah,
      );

      if (isClosed) return;

      if (ayahs.isEmpty) {
        emit(const RecitationError(AppErrors.notFound));
        return;
      }
      final showBasmala =
          surahNumber != 1 &&
          surahNumber != 9 &&
          ayahs.first.numberInSurah == 1;

      final formattedText = AyahTextFormatter.formatAyahs(
        ayahs: ayahs,
        showBasmala: showBasmala,
      );

      final tokens = RegExp(r'\s+|﴿[^﴾]*﴾|[^\s]+').allMatches(formattedText);

      _totalWordCount = tokens.where((token) {
        final value = token.group(0)!;

        return value.trim().isNotEmpty && !value.startsWith('﴿');
      }).length;

      emit(RecitationLoaded(ayahs: ayahs));
    } on Failure catch (failure) {
      if (!isClosed) {
        emit(RecitationError(failure.message));
      }
    } catch (_) {
      if (!isClosed) {
        emit(const RecitationError(AppErrors.unexpectedError));
      }
    }
  }

  Future<void> startListening() async {
    if (state is! RecitationLoaded ||
        _recordingManager.isRecording ||
        _recordingManager.isStopping ||
        isClosed) {
      return;
    }

    await stopAyahAudio();

    if (isClosed || state is! RecitationLoaded) return;

    _recordingManager.reset();

    _timerManager.resetDuration();
    _timerManager.resetWordHighlight();

    _updateRecordingState(
      (currentState) => currentState.copyWith(
        isRecording: true,
        isListening: false,
        currentWordIndex: -1,
        durationInSeconds: 0,
        clearRecordingError: true,
      ),
    );

    try {
      await _recordingManager.start(
        onSilenceReached: () {
          unawaited(stopListening());
        },
        onError: _onAudioStreamError,
        onDone: _onAudioStreamDone,
      );

      if (isClosed || !_recordingManager.isRecording) return;

      _startDurationTimer();
      _startWordHighlightTimer();

      _updateRecordingState(
        (currentState) =>
            currentState.copyWith(isRecording: true, isListening: true),
      );
    } on Failure catch (failure) {
      await _stopRecording(error: failure.message);
    } catch (_) {
      await _stopRecording(error: AppErrors.audioRecordingError);
    }
  }

  void _startDurationTimer() {
    _timerManager.startDurationTimer(
      onTick: (duration) {
        if (!_recordingManager.isRecording || isClosed) return;

        _updateRecordingState(
          (currentState) =>
              currentState.copyWith(durationInSeconds: duration.inSeconds),
        );
      },
    );
  }

  void _startWordHighlightTimer() {
    _timerManager.startWordHighlightTimer(
      totalWordCount: _totalWordCount,
      onWordChanged: (wordIndex) {
        if (!_recordingManager.isRecording || isClosed) return;

        _updateRecordingState(
          (currentState) => currentState.copyWith(currentWordIndex: wordIndex),
        );
      },
    );
  }

  void _onAudioStreamError(Object error) {
    if (!_recordingManager.isRecording ||
        _recordingManager.isStopping ||
        isClosed) {
      return;
    }

    unawaited(_stopRecording(error: AppErrors.audioRecordingError));
  }

  void _onAudioStreamDone() {
    if (!_recordingManager.isRecording ||
        _recordingManager.isStopping ||
        isClosed) {
      return;
    }

    unawaited(_stopRecording(error: AppErrors.audioRecordingError));
  }

  Future<void> stopListening() async {
    await _stopRecording();
  }

  Future<void> _stopRecording({String? error}) async {
    if (isClosed) return;

    if (!_recordingManager.isRecording && !_recordingManager.isStopping) {
      return;
    }

    _timerManager.pauseDurationTimer();
    _timerManager.stopWordHighlightTimer();

    try {
      await _recordingManager.stop();
    } on Failure catch (failure) {
      error ??= failure.message;
    } catch (_) {
      error ??= AppErrors.audioRecordingError;
    }

    if (isClosed) return;

    _updateRecordingState(
      (currentState) => currentState.copyWith(
        isRecording: false,
        isListening: false,
        durationInSeconds: _timerManager.elapsed.inSeconds,
        recordingError: error,
      ),
    );
  }

  Future<RecitationReport?> finishRecitation({
    required int surahNumber,
    required String surahName,
    required int startAyah,
    required int endAyah,
  }) async {
    if (state is! RecitationLoaded || isClosed) return null;

    await stopAyahAudio();
    await stopListening();

    if (isClosed) return null;

    final currentState = state;

    if (currentState is! RecitationLoaded) return null;

    if (currentState.recordingError != null) {
      return null;
    }

    final audioChunks = _recordingManager.recordedAudioChunks;

    if (audioChunks.isEmpty) {
      _setRecordingError('لم يتم تسجيل صوت. حاول التسجيل مرة أخرى.');
      return null;
    }

    try {
      final wavBytes = _processor.encodeAudio(audioChunks);

      final report = await checkRecitationUseCase(
        audioBytes: wavBytes,
        surahName: surahName,
        startAyah: startAyah,
        endAyah: endAyah,
      );

      _recordingManager.reset();

      return report;
    } on Failure catch (failure) {
      _setRecordingError(failure.message);
      return null;
    } catch (_) {
      _setRecordingError(AppErrors.unexpectedError);
      return null;
    }
  }

  void _setRecordingError(String message) {
    _timerManager.stopWordHighlightTimer();

    _updateRecordingState(
      (currentState) => currentState.copyWith(
        isRecording: false,
        isListening: false,
        recordingError: message,
      ),
    );
  }

  void _updateRecordingState(
    RecitationLoaded Function(RecitationLoaded currentState) update,
  ) {
    final currentState = state;

    if (currentState is! RecitationLoaded || isClosed) return;

    emit(update(currentState));
  }

  void nextAyah() {
    final currentState = state;

    if (currentState is! RecitationLoaded || !currentState.hasNextAyah) {
      return;
    }

    emit(
      currentState.copyWith(
        currentAyahIndex: currentState.currentAyahIndex + 1,
      ),
    );
  }

  void previousAyah() {
    final currentState = state;

    if (currentState is! RecitationLoaded || !currentState.hasPreviousAyah) {
      return;
    }

    emit(
      currentState.copyWith(
        currentAyahIndex: currentState.currentAyahIndex - 1,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _audioManager.dispose();

    await _recordingManager.dispose();

    _timerManager.dispose();

    return super.close();
  }
}
