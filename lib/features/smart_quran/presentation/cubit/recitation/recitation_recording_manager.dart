import 'dart:async';
import 'dart:typed_data';

import 'package:islami/core/services/voice_activity_detector.dart';
import 'package:islami/features/smart_quran/domain/repo/audio_recording_repository.dart';

class RecitationRecordingManager {
  final AudioRecordingRepository _audioRecordingRepository;

  final VoiceActivityDetector _voiceActivityDetector = VoiceActivityDetector(
    silenceThreshold: 500,
    silenceLimit: const Duration(seconds: 1),
  );

  final List<Uint8List> _recordedAudioChunks = [];

  StreamSubscription<Uint8List>? _audioSubscription;

  bool _shouldKeepRecording = false;
  bool _isStopping = false;

  Future<void>? _stopFuture;

  RecitationRecordingManager({
    required AudioRecordingRepository audioRecordingRepository,
  }) : _audioRecordingRepository = audioRecordingRepository;

  bool get isRecording =>
      _shouldKeepRecording || _audioRecordingRepository.isRecording;

  bool get isStopping => _isStopping;

  List<Uint8List> get recordedAudioChunks =>
      List.unmodifiable(_recordedAudioChunks);

  void reset() {
    _recordedAudioChunks.clear();
    _voiceActivityDetector.reset();
  }

  Future<void> start({
    required void Function() onSilenceReached,
    required void Function(Object error) onError,
    required void Function() onDone,
  }) async {
    if (_shouldKeepRecording ||
        _isStopping ||
        _audioRecordingRepository.isRecording) {
      return;
    }

    _recordedAudioChunks.clear();
    _voiceActivityDetector.reset();

    _shouldKeepRecording = true;

    try {
      final audioStream = await _audioRecordingRepository.startRecording();

      if (!_shouldKeepRecording) {
        if (_audioRecordingRepository.isRecording) {
          await _audioRecordingRepository.stopRecording();
        }
        return;
      }

      _audioSubscription = audioStream.listen(
        (audioData) {
          if (!_shouldKeepRecording || _isStopping) return;

          _recordedAudioChunks.add(Uint8List.fromList(audioData));

          _voiceActivityDetector.processChunk(audioData);

          if (_voiceActivityDetector.hasReachedSilenceLimit) {
            onSilenceReached();
          }
        },
        onError: onError,
        onDone: onDone,
        cancelOnError: false,
      );
    } catch (_) {
      _shouldKeepRecording = false;
      rethrow;
    }
  }

  Future<void> stop() async {
    final existingStop = _stopFuture;

    if (existingStop != null) {
      await existingStop;
      return;
    }

    if (!_shouldKeepRecording && !_audioRecordingRepository.isRecording) {
      return;
    }

    _isStopping = true;
    _shouldKeepRecording = false;

    final stopFuture = _performStop();

    _stopFuture = stopFuture;

    try {
      await stopFuture;
    } finally {
      _stopFuture = null;
      _isStopping = false;
    }
  }

  Future<void> _performStop() async {
    await _audioSubscription?.cancel();
    _audioSubscription = null;

    if (_audioRecordingRepository.isRecording) {
      await _audioRecordingRepository.stopRecording();
    }
  }

  Future<void> dispose() async {
    await stop();
    reset();
  }
}
