import 'package:injectable/injectable.dart';
import '../repo/smart_quran_repository.dart';

@lazySingleton
class GetAyahAudioUrlsUseCase {
  final SmartQuranRepository repository;

  GetAyahAudioUrlsUseCase({required this.repository});

  Future<List<String>> call({
    required int surahNumber,
    required int startAyah,
    required int endAyah,
  }) {
    return repository.getAyahAudioUrls(
      surahNumber: surahNumber,
      startAyah: startAyah,
      endAyah: endAyah,
    );
  }
}
