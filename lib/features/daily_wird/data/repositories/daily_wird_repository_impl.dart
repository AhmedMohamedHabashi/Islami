import 'package:injectable/injectable.dart';
import 'package:islami/features/daily_wird/data/datasources/daily_wird_local_data_source.dart';
import 'package:islami/features/daily_wird/data/models/daily_wird_model.dart';
import 'package:islami/features/daily_wird/domain/entities/daily_wird_entity.dart';
import 'package:islami/features/daily_wird/domain/repositories/daily_wird_repository.dart';

@LazySingleton(as: DailyWirdRepository)
class DailyWirdRepositoryImpl implements DailyWirdRepository {
  final DailyWirdLocalDataSource _localDataSource;

  DailyWirdRepositoryImpl({required DailyWirdLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  @override
  Future<DailyWirdEntity?> getDailyWird() async {
    return _localDataSource.getDailyWird();
  }

  @override
  Future<void> saveDailyWird(DailyWirdEntity wird) async {
    final model = DailyWirdModel.fromEntity(wird);
    await _localDataSource.saveDailyWird(model);
  }

  @override
  Future<void> completeDailyWird({required DateTime date}) async {
    await _localDataSource.completeDailyWird(date: date);
  }
}
