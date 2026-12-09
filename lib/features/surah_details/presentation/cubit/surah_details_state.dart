part of 'surah_details_cubit.dart';

sealed class SurahDetailsState extends Equatable {
  const SurahDetailsState();

  @override
  List<Object?> get props => [];
}

class SurahDetailsInitial extends SurahDetailsState {
  const SurahDetailsInitial();
}

class SurahDetailsLoading extends SurahDetailsState {
  const SurahDetailsLoading();
}

class SurahDetailsLoaded extends SurahDetailsState {
  final String content;

  const SurahDetailsLoaded({required this.content});

  @override
  List<Object?> get props => [content];
}

class SurahDetailsError extends SurahDetailsState {
  final String message;

  const SurahDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
