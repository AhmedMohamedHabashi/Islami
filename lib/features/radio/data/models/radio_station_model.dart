import '../../domain/entities/radio_station_entity.dart';

class RadioStationModel extends RadioStationEntity {
  const RadioStationModel({
    required super.id,
    required super.name,
    required super.url,
  });

  factory RadioStationModel.fromJson(Map<String, dynamic> json) {
    return RadioStationModel(
      id: json['id'] as int,
      name: (json['name'] as String? ?? '').replaceAll(
        RegExp(r'^[\s*\-]+|[\s*\-]+$'),
        '',
      ),
      url: json['url'] as String? ?? '',
    );
  }
}
