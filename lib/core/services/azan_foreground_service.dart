import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';

const String _kAzanIdKey = 'azan_alarm_id';
const String _kAzanMutedKey = 'azan_is_muted';
const String _kCmdSetMute = 'set_mute';
const String _kEventAzanStarted = 'azan_started';
const String _kEventAzanFinished = 'azan_finished';

const String _kAzanChannelId = 'islami_azan_heads_up_channel';

void initAzanForegroundTaskOptions() {
  FlutterForegroundTask.init(
    androidNotificationOptions: AndroidNotificationOptions(
      channelId: _kAzanChannelId,
      channelName: 'الأذان',
      channelDescription: 'إشعار وتشغيل الأذان في الخلفية',
      channelImportance: NotificationChannelImportance.HIGH,
      priority: NotificationPriority.HIGH,
      playSound: true,
      enableVibration: true,
      onlyAlertOnce: true,
    ),
    iosNotificationOptions: const IOSNotificationOptions(
      showNotification: true,
      playSound: true,
    ),
    foregroundTaskOptions: ForegroundTaskOptions(
      eventAction: ForegroundTaskEventAction.nothing(),
      autoRunOnBoot: false,
      autoRunOnMyPackageReplaced: false,
      allowWakeLock: true,
      allowWifiLock: false,
    ),
  );
}

Future<void> startFullAzanForegroundService(int id) async {
  initAzanForegroundTaskOptions();

  final prayerName = _prayerTitleFromId(id);

  final isRunning = await FlutterForegroundTask.isRunningService;
  if (isRunning) {
    await FlutterForegroundTask.updateService(
      notificationTitle: 'حان الآن وقت صلاة $prayerName',
      notificationText: 'جاري رفع الأذان...',
    );
    return;
  }

  await FlutterForegroundTask.startService(
    serviceId: 1001,
    notificationTitle: 'حان الآن وقت صلاة $prayerName',
    notificationText: 'جاري رفع الأذان...',
    callback: startAzanForegroundTaskCallback,
  );
}

Future<void> stopFullAzanForegroundService() async {
  await FlutterForegroundTask.stopService();
}

Future<void> setAzanServiceMuted(bool muted) async {
  try {
    FlutterForegroundTask.sendDataToTask({'cmd': _kCmdSetMute, 'muted': muted});
  } catch (_) {}
  await FlutterForegroundTask.saveData(key: _kAzanMutedKey, value: muted);
}

Future<bool> getAzanServiceMuted() async {
  return await FlutterForegroundTask.getData<bool>(key: _kAzanMutedKey) ??
      false;
}

String _prayerTitleFromId(int id) {
  switch (id) {
    case 101:
      return 'الفجر';
    case 102:
      return 'الظهر';
    case 103:
      return 'العصر';
    case 104:
      return 'المغرب';
    case 105:
      return 'العشاء';
    default:
      return 'الصلاة';
  }
}

@pragma('vm:entry-point')
void startAzanForegroundTaskCallback() {
  FlutterForegroundTask.setTaskHandler(AzanForegroundTaskHandler());
}

class AzanForegroundTaskHandler extends TaskHandler {
  AudioPlayer? _player;
  StreamSubscription<void>? _completeSub;
  StreamSubscription<PlayerState>? _stateSub;
  bool _isStopping = false;
  bool _isMuted = false;

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
    _isStopping = false;
    final alarmId =
        await FlutterForegroundTask.getData<int>(key: _kAzanIdKey) ?? 102;
    _isMuted =
        await FlutterForegroundTask.getData<bool>(key: _kAzanMutedKey) ?? false;

    final prayerName = _prayerTitleFromId(alarmId);
    await FlutterForegroundTask.updateService(
      notificationTitle: 'حان الآن وقت صلاة $prayerName',
      notificationText: 'جاري رفع الأذان...',
    );

    FlutterForegroundTask.sendDataToMain(_kEventAzanStarted);

    final assetPath = alarmId == 101
        ? 'audio/azan_fajr.mp3'
        : 'audio/azan_regular.mp3';

    final player = AudioPlayer();
    _player = player;
    final completer = Completer<void>();

    _stateSub = player.onPlayerStateChanged.listen((state) {
      if (state == PlayerState.stopped && !completer.isCompleted) {
        completer.complete();
      }
    });

    _completeSub = player.onPlayerComplete.listen((_) {
      if (!completer.isCompleted) {
        completer.complete();
      }
    });

    try {
      await player.setAudioContext(
        AudioContext(
          android: AudioContextAndroid(
            isSpeakerphoneOn: false,
            stayAwake: true,
            contentType: AndroidContentType.music,
            usageType: AndroidUsageType.media,
            audioFocus: AndroidAudioFocus.gainTransientMayDuck,
          ),
        ),
      );
      await player.setReleaseMode(ReleaseMode.stop);

      await player.setVolume(_isMuted ? 0.0 : 1.0);
      await player.play(AssetSource(assetPath));

      await completer.future;
    } catch (_) {
    } finally {
      await _cleanupAndStopService();
    }
  }

  @override
  void onReceiveData(Object data) {
    if (data is Map && data['cmd'] == _kCmdSetMute) {
      final muted = data['muted'] == true;
      _isMuted = muted;
      _player?.setVolume(muted ? 0.0 : 1.0);
    }
  }

  @override
  void onRepeatEvent(DateTime timestamp) {}

  @override
  Future<void> onDestroy(DateTime timestamp) async {
    await _cleanupPlayerOnly();
    await FlutterForegroundTask.removeData(key: _kAzanIdKey);
    FlutterForegroundTask.sendDataToMain(_kEventAzanFinished);
  }

  Future<void> _cleanupPlayerOnly() async {
    await _stateSub?.cancel();
    _stateSub = null;
    await _completeSub?.cancel();
    _completeSub = null;

    final player = _player;
    _player = null;
    if (player != null) {
      try {
        await player.stop();
      } catch (_) {}
      try {
        await player.dispose();
      } catch (_) {}
    }
  }

  Future<void> _cleanupAndStopService() async {
    if (_isStopping) return;
    _isStopping = true;
    await _cleanupPlayerOnly();
    await FlutterForegroundTask.stopService();
  }
}
