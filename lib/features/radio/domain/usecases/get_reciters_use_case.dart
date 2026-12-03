import 'package:injectable/injectable.dart';
import 'package:islami/features/radio/domain/entities/reciter_entities.dart';
import '../repositories/radio_repository.dart';

@lazySingleton
class GetRecitersUseCase {
  final RadioRepository repository;

  GetRecitersUseCase(this.repository);

  Future<List<ReciterEntity>> call(String language) {
    return repository.getReciters(language);
  }
}
