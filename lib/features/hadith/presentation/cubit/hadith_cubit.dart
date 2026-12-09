import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/exceptions.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';
import 'package:islami/features/hadith/domain/usecases/get_hadiths_usecase.dart';

part 'hadith_state.dart';

@injectable
class HadithCubit extends Cubit<HadithState> {
  final GetHadithsUseCase getHadithsUseCase;

  HadithCubit(this.getHadithsUseCase) : super(const HadithInitial());

  Future<void> loadHadiths() async {
    emit(const HadithLoading());

    try {
      final hadiths = await getHadithsUseCase();
      emit(HadithLoaded(hadiths: hadiths));
    } catch (e) {
      _handleError(e);
    }
  }

  void changePage(int index) {
    final current = state;
    if (current is HadithLoaded) {
      emit(current.copyWith(currentIndex: index));
    }
  }

  void _handleError(Object e) {
    if (e is NetworkException) {
      emit(const HadithError(AppErrors.networkError));
    } else if (e is AppTimeoutException) {
      emit(const HadithError(AppErrors.timeoutError));
    } else if (e is ServerException) {
      emit(const HadithError(AppErrors.serverError));
    } else {
      emit(const HadithError(AppErrors.unexpectedError));
    }
  }
}
