import 'package:islami/features/smart_quran/domain/entities/recitation_report.dart';

abstract class RecitationRepository {
  Future<RecitationReport> checkRecitation({
    required List<int> audioBytes,
    required String surahName,
    required int startAyah,
    required int endAyah,
  });
}
