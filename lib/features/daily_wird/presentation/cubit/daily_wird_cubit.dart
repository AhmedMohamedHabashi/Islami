import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/features/daily_wird/domain/entities/daily_wird_entity.dart';
import 'package:islami/features/daily_wird/domain/usecases/complete_daily_wird_usecase.dart';
import 'package:islami/features/daily_wird/domain/usecases/get_daily_wird_usecase.dart';
import 'package:islami/features/daily_wird/domain/usecases/save_daily_wird_usecase.dart';

part 'daily_wird_state.dart';

@injectable
class DailyWirdCubit extends Cubit<DailyWirdState> {
  final GetDailyWirdUseCase _getDailyWirdUseCase;
  final SaveDailyWirdUseCase _saveDailyWirdUseCase;
  final CompleteDailyWirdUseCase _completeDailyWirdUseCase;

  DailyWirdCubit({
    required GetDailyWirdUseCase getDailyWirdUseCase,
    required SaveDailyWirdUseCase saveDailyWirdUseCase,
    required CompleteDailyWirdUseCase completeDailyWirdUseCase,
  }) : _getDailyWirdUseCase = getDailyWirdUseCase,
       _saveDailyWirdUseCase = saveDailyWirdUseCase,
       _completeDailyWirdUseCase = completeDailyWirdUseCase,
       super(const DailyWirdInitial());

  Future<void> loadDailyWird() async {
    emit(const DailyWirdLoading());

    try {
      final wird = await _getDailyWirdUseCase();

      if (isClosed) return;

      if (wird == null) {
        emit(const DailyWirdEmpty());
        return;
      }

      emit(DailyWirdLoaded(wird));
    } catch (_) {
      if (!isClosed) {
        emit(const DailyWirdError(AppErrors.unexpectedError));
      }
    }
  }

  Future<void> saveDailyWird(DailyWirdEntity wird) async {
    if (!wird.isValid) return;

    try {
      await _saveDailyWirdUseCase(wird);

      if (isClosed) return;

      emit(DailyWirdLoaded(wird));
    } catch (_) {
      if (!isClosed) {
        emit(const DailyWirdError(AppErrors.unexpectedError));
      }
    }
  }

  Future<void> completeDailyWird() async {
    try {
      await _completeDailyWirdUseCase(date: DateTime.now());

      if (isClosed) return;

      await loadDailyWird();
    } catch (_) {
      if (!isClosed) {
        emit(const DailyWirdError(AppErrors.unexpectedError));
      }
    }
  }
}
