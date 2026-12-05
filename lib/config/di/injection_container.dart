import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/config/di/injection_container.config.dart';

final sl = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)
Future<void> init() async {
  await AndroidAlarmManager.initialize();
  $initGetIt(sl);
}
