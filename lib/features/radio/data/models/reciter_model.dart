import 'package:islami/features/radio/domain/entities/reciter_entities.dart';

class ReciterModel extends ReciterEntity {
  const ReciterModel({
    required super.id,
    required super.name,
    required super.moshaf,
  });

  factory ReciterModel.fromJson(Map<String, dynamic> json) {
    return ReciterModel(
      id: json['id'] as int,
      name: (json['name'] as String).trim(),
      moshaf: (json['moshaf'] as List<dynamic>? ?? [])
          .map((e) => MoshafModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class MoshafModel extends MoshafEntity {
  const MoshafModel({
    required super.id,
    required super.name,
    required super.server,
    required super.surahList,
  });

  factory MoshafModel.fromJson(Map<String, dynamic> json) {
    final rawList = json['surah_list'] as String? ?? '';
    return MoshafModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      server: json['server'] as String? ?? '',
      surahList: rawList.isEmpty
          ? []
          : rawList.split(',').map(int.parse).toList(),
    );
  }
}
