import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/failures.dart';
import 'package:islami/features/azkar/domain/usecases/get_zkars_by_category_usecase.dart';
import 'package:islami/features/azkar/presentaion/cubit/azkar/azkar_details_state.dart';

@injectable
class AzkarDetailsCubit extends Cubit<AzkarDetailsState> {
  final GetZkarsByCategoryUseCase getZkarsByCategoryUseCase;

  AzkarDetailsCubit(this.getZkarsByCategoryUseCase)
    : super(AzkarDetailsInitial());

  Future<void> fetchZkars(String categoryName) async {
    if (isClosed) return;

    emit(AzkarDetailsLoading());

    try {
      final zkarsList = await getZkarsByCategoryUseCase(categoryName);

      if (isClosed) return;

      if (zkarsList.isEmpty) {
        emit(AzkarDetailsError(message: AppErrors.notFound));
        return;
      }

      emit(AzkarDetailsLoaded(zkarsList: zkarsList));
    } on Failure catch (failure) {
      if (!isClosed) {
        emit(AzkarDetailsError(message: failure.message));
      }
    } catch (_) {
      if (!isClosed) {
        emit(AzkarDetailsError(message: AppErrors.unexpectedError));
      }
    }
  }
}
