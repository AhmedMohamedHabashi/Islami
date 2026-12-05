import 'package:flutter/foundation.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:islami/config/di/injection_container.dart';
import 'package:islami/core/services/audio_interruption_service.dart';
import 'package:islami/core/services/azan_foreground_service.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_state.dart';

class AzanAudioController {
  final AudioInterruptionService _interruptions =
      sl<AudioInterruptionService>();
  bool _isMuted = false;
  bool _isAzanPlaying = false;
  PrayerTimesLoaded? pendingState;
  VoidCallback? _onAzanFinished;

  bool get isMuted => _isMuted;
  bool get isAzanPlaying => _isAzanPlaying;

  void _setAzanPlaying(bool value) {
    if (_isAzanPlaying == value) return;
    _isAzanPlaying = value;
    if (value) {
      _interruptions.begin();
    } else {
      _interruptions.end();
    }
  }

  void attachTaskCallback(VoidCallback onAzanFinished) {
    _onAzanFinished = onAzanFinished;
    FlutterForegroundTask.addTaskDataCallback(_handleTaskData);
  }

  void detachTaskCallback() {
    FlutterForegroundTask.removeTaskDataCallback(_handleTaskData);
    _onAzanFinished = null;
  }

  void _handleTaskData(Object data) {
    if (data == 'azan_started') {
      _setAzanPlaying(true);
    } else if (data == 'azan_finished') {
      finishPlaying();
    }
  }

  Future<void> markAzanStarted() async {
    try {
      final alarmId = await FlutterForegroundTask.getData<int>(
        key: 'azan_alarm_id',
      );
      _setAzanPlaying(alarmId != null);
    } catch (_) {
      _setAzanPlaying(false);
    }
  }

  void finishPlaying() {
    if (!_isAzanPlaying) return;
    _setAzanPlaying(false);
    _onAzanFinished?.call();
  }

  Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    await setAzanServiceMuted(_isMuted);
  }

  void dispose() {
    detachTaskCallback();
    _setAzanPlaying(false);
    pendingState = null;
  }
}
