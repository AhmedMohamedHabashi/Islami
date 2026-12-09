import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:islami/core/services/azan_foreground_service.dart';

const String _kAzanIdKey = 'azan_alarm_id';

@pragma('vm:entry-point')
Future<void> azanBackgroundAlarmCallback(int id) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();

  try {
    await FlutterForegroundTask.saveData(key: _kAzanIdKey, value: id);
    await startFullAzanForegroundService(id);
  } catch (_) {}
}
