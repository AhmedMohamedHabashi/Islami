import 'package:injectable/injectable.dart';
import 'package:islami/features/hadith/data/datasources/hadith_remote_data_source.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';
import 'package:islami/features/hadith/domain/repositories/hadith_repository.dart';

@LazySingleton(as: HadithRepository)
class HadithRepositoryImpl implements HadithRepository {
  final HadithRemoteDataSource remoteDataSource;

  HadithRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<HadithEntity>> getHadiths() => remoteDataSource.fetchHadiths();
}
