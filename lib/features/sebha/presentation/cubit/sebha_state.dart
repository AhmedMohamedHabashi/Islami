import 'package:equatable/equatable.dart';
import 'package:islami/features/sebha/domain/entities/sebha_progress_entity.dart';
import 'package:islami/features/sebha/domain/entities/zekr_entity.dart';

class SebhaState extends Equatable {
  const SebhaState({
    this.isLoaded = false,
    this.azkar = const <ZekrEntity>[],
    this.progress = const SebhaProgressEntity(),
  });

  final bool isLoaded;
  final List<ZekrEntity> azkar;
  final SebhaProgressEntity progress;

  String get currentZekr =>
      azkar.isEmpty ? '' : azkar[progress.zekrIndex].text;

  SebhaState copyWith({
    bool? isLoaded,
    List<ZekrEntity>? azkar,
    SebhaProgressEntity? progress,
  }) {
    return SebhaState(
      isLoaded: isLoaded ?? this.isLoaded,
      azkar: azkar ?? this.azkar,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [isLoaded, azkar, progress];
}