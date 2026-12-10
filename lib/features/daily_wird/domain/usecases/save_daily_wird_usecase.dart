import 'package:injectable/injectable.dart';
import 'package:islami/features/daily_wird/domain/entities/daily_wird_entity.dart';
import 'package:islami/features/daily_wird/domain/repositories/daily_wird_repository.dart';

@lazySingleton
class SaveDailyWirdUseCase {
  final DailyWirdRepository _repository;

  SaveDailyWirdUseCase(this._repository);

  Future<void> call(DailyWirdEntity wird) {
    return _repository.saveDailyWird(wird);
  }
}
