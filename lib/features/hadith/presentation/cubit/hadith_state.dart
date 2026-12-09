part of 'hadith_cubit.dart';

sealed class HadithState extends Equatable {
  const HadithState();

  @override
  List<Object?> get props => [];
}

final class HadithInitial extends HadithState {
  const HadithInitial();
}

final class HadithLoading extends HadithState {
  const HadithLoading();
}

final class HadithLoaded extends HadithState {
  const HadithLoaded({required this.hadiths, this.currentIndex = 0});

  final List<HadithEntity> hadiths;
  final int currentIndex;

  HadithLoaded copyWith({int? currentIndex}) => HadithLoaded(
    hadiths: hadiths,
    currentIndex: currentIndex ?? this.currentIndex,
  );

  @override
  List<Object?> get props => [hadiths, currentIndex];
}

final class HadithError extends HadithState {
  const HadithError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
