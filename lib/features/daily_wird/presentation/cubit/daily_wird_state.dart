part of 'daily_wird_cubit.dart';

sealed class DailyWirdState extends Equatable {
  const DailyWirdState();

  @override
  List<Object?> get props => [];
}

final class DailyWirdInitial extends DailyWirdState {
  const DailyWirdInitial();
}

final class DailyWirdLoading extends DailyWirdState {
  const DailyWirdLoading();
}

final class DailyWirdEmpty extends DailyWirdState {
  const DailyWirdEmpty();
}

final class DailyWirdLoaded extends DailyWirdState {
  final DailyWirdEntity wird;

  const DailyWirdLoaded(this.wird);

  @override
  List<Object?> get props => [wird];
}

final class DailyWirdError extends DailyWirdState {
  final String message;

  const DailyWirdError(this.message);

  @override
  List<Object?> get props => [message];
}
