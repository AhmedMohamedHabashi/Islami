import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/failures.dart';
import 'package:islami/features/time/domain/usecases/get_azkar_categories_usecase.dart';
import 'package:islami/features/time/presentation/cubit/azkar/azkar_state.dart';

@injectable
class AzkarCubit extends Cubit<AzkarState> {
  final GetAzkarCategoriesUseCase getAzkarCategoriesUseCase;

  AzkarCubit({required this.getAzkarCategoriesUseCase}) : super(AzkarInitial());

  Future<void> fetchAzkarCategories() async {
    if (isClosed) return;

    emit(AzkarLoading());

    try {
      final categoriesList = await getAzkarCategoriesUseCase();

      if (isClosed) return;

      if (categoriesList.isEmpty) {
        emit(AzkarError(message: AppErrors.notFound));
        return;
      }

      emit(AzkarLoaded(categoriesList: categoriesList));
    } on Failure catch (failure) {
      if (!isClosed) {
        emit(AzkarError(message: failure.message));
      }
    } catch (_) {
      if (!isClosed) {
        emit(AzkarError(message: AppErrors.unexpectedError));
      }
    }
  }
}
