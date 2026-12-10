import 'package:islami/features/daily_wird/domain/entities/daily_wird_entity.dart';

class DailyWirdModel extends DailyWirdEntity {
  const DailyWirdModel({
    required super.surahNumber,
    required super.surahName,
    required super.startAyah,
    required super.endAyah,
    super.completedDates,
  });

  factory DailyWirdModel.fromJson(Map<String, dynamic> json) {
    return DailyWirdModel(
      surahNumber: json['surahNumber'] as int,
      surahName: json['surahName'] as String,
      startAyah: json['startAyah'] as int,
      endAyah: json['endAyah'] as int,
      completedDates: List<String>.from(json['completedDates'] ?? const []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'surahNumber': surahNumber,
      'surahName': surahName,
      'startAyah': startAyah,
      'endAyah': endAyah,
      'completedDates': completedDates,
    };
  }

  factory DailyWirdModel.fromEntity(DailyWirdEntity entity) {
    return DailyWirdModel(
      surahNumber: entity.surahNumber,
      surahName: entity.surahName,
      startAyah: entity.startAyah,
      endAyah: entity.endAyah,
      completedDates: entity.completedDates,
    );
  }
}
