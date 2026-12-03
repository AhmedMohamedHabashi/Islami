import 'package:injectable/injectable.dart';
import 'package:islami/features/radio/domain/entities/reciter_entities.dart';
import '../../domain/entities/radio_station_entity.dart';
import '../../domain/repositories/radio_repository.dart';
import '../datasources/radio_remote_data_source.dart';

@LazySingleton(as: RadioRepository)
class RadioRepositoryImpl implements RadioRepository {
  final RadioRemoteDataSource remoteDataSource;

  RadioRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ReciterEntity>> getReciters(String language) async {
    final models = await remoteDataSource.getReciters(language);
    return models;
  }

  @override
  Future<List<RadioStationEntity>> getRadios(String language) async {
    final models = await remoteDataSource.getRadios(language);
    return models;
  }
}
