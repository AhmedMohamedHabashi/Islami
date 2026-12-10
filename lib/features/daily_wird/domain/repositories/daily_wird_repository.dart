import 'package:islami/features/daily_wird/domain/entities/daily_wird_entity.dart';

abstract class DailyWirdRepository {
  Future<DailyWirdEntity?> getDailyWird();

  Future<void> saveDailyWird(DailyWirdEntity wird);

  Future<void> completeDailyWird({required DateTime date});
}
