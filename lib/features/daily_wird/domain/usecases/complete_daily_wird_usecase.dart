import 'package:injectable/injectable.dart';
import 'package:islami/features/daily_wird/domain/repositories/daily_wird_repository.dart';

@lazySingleton
class CompleteDailyWirdUseCase {
  final DailyWirdRepository _repository;

  CompleteDailyWirdUseCase(this._repository);

  Future<void> call({required DateTime date}) {
    return _repository.completeDailyWird(date: date);
  }
}
