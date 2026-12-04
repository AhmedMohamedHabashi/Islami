import 'package:flutter/foundation.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:islami/core/services/azan_foreground_service.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_state.dart';

class AzanAudioController {
  bool _isMuted = false;
  bool _isAzanPlaying = false;
  PrayerTimesLoaded? pendingState;
  VoidCallback? _onAzanFinished;

  bool get isMuted => _isMuted;
  bool get isAzanPlaying => _isAzanPlaying;

  void attachTaskCallback(VoidCallback onAzanFinished) {
    _onAzanFinished = onAzanFinished;
    FlutterForegroundTask.addTaskDataCallback(_handleTaskData);
  }

  void detachTaskCallback() {
    FlutterForegroundTask.removeTaskDataCallback(_handleTaskData);
    _onAzanFinished = null;
  }

  void _handleTaskData(Object data) {
    if (data == 'azan_finished') {
      finishPlaying();
    }
  }

  Future<void> markAzanStarted() async {
    try {
      final alarmId = await FlutterForegroundTask.getData<int>(
        key: 'azan_alarm_id',
      );
      final isRunning = await FlutterForegroundTask.isRunningService;
      _isAzanPlaying = (alarmId != null && isRunning);
    } catch (_) {
      _isAzanPlaying = false;
    }
  }

  void finishPlaying() {
    if (!_isAzanPlaying) return;
    _isAzanPlaying = false;
    _onAzanFinished?.call();
  }

  Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    await setAzanServiceMuted(_isMuted);
  }

  void dispose() {
    detachTaskCallback();
    pendingState = null;
  }
}
