import 'package:injectable/injectable.dart';
import 'package:islami/features/smart_quran/domain/entities/recitation_report.dart';
import 'package:islami/features/smart_quran/domain/repo/recitation_repository.dart';

@lazySingleton
class CheckRecitationUseCase {
  final RecitationRepository repository;

  CheckRecitationUseCase({required this.repository});

  Future<RecitationReport> call({
    required List<int> audioBytes,
    required String surahName,
    required int startAyah,
    required int endAyah,
  }) {
    return repository.checkRecitation(
      audioBytes: audioBytes,
      surahName: surahName,
      startAyah: startAyah,
      endAyah: endAyah,
    );
  }
}
