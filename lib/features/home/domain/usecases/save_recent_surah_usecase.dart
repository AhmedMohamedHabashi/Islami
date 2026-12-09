import 'package:islami/features/home/domain/repositories/home_repository.dart';

class SaveRecentSurahUseCase {
  final HomeRepository repository;

  SaveRecentSurahUseCase({required this.repository});

  Future<void> call(int surahNumber) {
    return repository.saveRecentSurah(surahNumber);
  }
}
