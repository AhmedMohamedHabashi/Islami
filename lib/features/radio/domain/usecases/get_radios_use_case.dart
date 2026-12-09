import 'package:injectable/injectable.dart';
import 'package:islami/features/radio/domain/entities/radio_station_entity.dart';
import '../repositories/radio_repository.dart';

@lazySingleton
class GetRadiosUseCase {
  final RadioRepository repository;

  GetRadiosUseCase(this.repository);

  Future<List<RadioStationEntity>> call(String language) {
    return repository.getRadios(language);
  }
}
