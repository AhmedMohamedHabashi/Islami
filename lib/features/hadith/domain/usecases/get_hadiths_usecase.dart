import 'package:injectable/injectable.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';
import 'package:islami/features/hadith/domain/repositories/hadith_repository.dart';

@LazySingleton()
class GetHadithsUseCase {
  final HadithRepository repository;

  GetHadithsUseCase(this.repository);

  Future<List<HadithEntity>> call() => repository.getHadiths();
}
