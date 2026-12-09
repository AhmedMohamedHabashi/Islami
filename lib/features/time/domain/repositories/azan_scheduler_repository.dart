import 'package:islami/features/time/domain/entities/azan_schedule_entity.dart';

abstract class AzanSchedulerRepository {
  Future<void> scheduleAzanList(List<AzanScheduleEntity> schedules);
  Future<void> cancelAllAzanSchedules();
}
