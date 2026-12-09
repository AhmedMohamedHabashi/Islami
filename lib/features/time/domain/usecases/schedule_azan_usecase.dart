import 'package:injectable/injectable.dart';
import 'package:islami/features/time/domain/entities/azan_schedule_entity.dart';
import 'package:islami/features/time/domain/repositories/azan_scheduler_repository.dart';

@lazySingleton
class ScheduleAzanUseCase {
  final AzanSchedulerRepository _repository;

  const ScheduleAzanUseCase(this._repository);

  Future<void> call(List<AzanScheduleEntity> schedules) {
    return _repository.scheduleAzanList(schedules);
  }
}
