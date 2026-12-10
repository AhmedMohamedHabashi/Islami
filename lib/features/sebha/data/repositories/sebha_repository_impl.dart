import 'package:injectable/injectable.dart';
import 'package:islami/features/sebha/data/datasources/sebha_local_data_source.dart';
import 'package:islami/features/sebha/domain/entities/zekr_entity.dart';
import 'package:islami/features/sebha/domain/repositories/sebha_repository.dart';

@LazySingleton(as: SebhaRepository)
class SebhaRepositoryImpl implements SebhaRepository {
  SebhaRepositoryImpl({required SebhaLocalDataSource local}) : _local = local;

  final SebhaLocalDataSource _local;

  @override
  Future<List<ZekrEntity>> getAzkar() async => _local.getAzkar();
}
