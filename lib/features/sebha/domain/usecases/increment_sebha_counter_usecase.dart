import 'package:injectable/injectable.dart';
import 'package:islami/features/sebha/domain/entities/sebha_progress_entity.dart';

/// The sebha rule:
/// count up to [maxCount], then move to the next zekr and start again.
@lazySingleton
class IncrementSebhaCounterUseCase {
  const IncrementSebhaCounterUseCase();

  static const int maxCount = 33;

  SebhaProgressEntity call({
    required SebhaProgressEntity current,
    required int azkarCount,
  }) {
    if (current.counter >= maxCount) {
      return SebhaProgressEntity(
        zekrIndex: (current.zekrIndex + 1) % azkarCount,
        counter: 1,
      );
    }
    return SebhaProgressEntity(
      zekrIndex: current.zekrIndex,
      counter: current.counter + 1,
    );
  }
}