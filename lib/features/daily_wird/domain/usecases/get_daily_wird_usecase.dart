import 'package:injectable/injectable.dart';
import 'package:islami/features/daily_wird/domain/entities/daily_wird_entity.dart';
import 'package:islami/features/daily_wird/domain/repositories/daily_wird_repository.dart';

@lazySingleton
class GetDailyWirdUseCase {
  final DailyWirdRepository _repository;

  GetDailyWirdUseCase(this._repository);

  Future<DailyWirdEntity?> call() {
    return _repository.getDailyWird();
  }
}
