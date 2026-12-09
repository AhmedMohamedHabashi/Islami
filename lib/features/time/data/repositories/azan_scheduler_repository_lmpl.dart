import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/utils/functions/azan_scheduler_callback.dart';
import 'package:islami/features/time/domain/entities/azan_schedule_entity.dart';
import 'package:islami/features/time/domain/repositories/azan_scheduler_repository.dart';

@LazySingleton(as: AzanSchedulerRepository)
class AzanSchedulerRepositoryImpl implements AzanSchedulerRepository {
  static const List<int> _azanAlarmIds = [101, 102, 103, 104, 105];

  @override
  Future<void> scheduleAzanList(List<AzanScheduleEntity> schedules) async {
    final now = DateTime.now();

    for (final schedule in schedules) {
      if (!schedule.scheduledTime.isAfter(now)) continue;

      await AndroidAlarmManager.oneShotAt(
        schedule.scheduledTime,
        schedule.id,
        azanBackgroundAlarmCallback,
        exact: true,
        wakeup: true,
        allowWhileIdle: true,
        rescheduleOnReboot: true,
      );
    }
  }

  @override
  Future<void> cancelAllAzanSchedules() async {
    for (final id in _azanAlarmIds) {
      await AndroidAlarmManager.cancel(id);
    }
  }
}
