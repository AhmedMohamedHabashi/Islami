import 'package:islami/features/radio/domain/entities/reciter_entities.dart';

import '../entities/radio_station_entity.dart';

abstract class RadioRepository {
  Future<List<ReciterEntity>> getReciters(String language);
  Future<List<RadioStationEntity>> getRadios(String language);
}
