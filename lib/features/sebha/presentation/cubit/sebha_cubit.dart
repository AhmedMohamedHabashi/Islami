import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/features/sebha/domain/entities/zekr_entity.dart';
import 'package:islami/features/sebha/domain/usecases/get_azkar_usecase.dart';
import 'package:islami/features/sebha/domain/usecases/increment_sebha_counter_usecase.dart';
import 'package:islami/features/sebha/presentation/cubit/sebha_state.dart';

@injectable
class SebhaCubit extends Cubit<SebhaState> {
  SebhaCubit({
    required GetAzkarUseCase getAzkar,
    required IncrementSebhaCounterUseCase incrementCounter,
  }) : _getAzkar = getAzkar,
       _incrementCounter = incrementCounter,
       super(const SebhaState());

  final GetAzkarUseCase _getAzkar;
  final IncrementSebhaCounterUseCase _incrementCounter;

  Future<void> load() async {
    final List<ZekrEntity> azkar = await _getAzkar();
    emit(state.copyWith(isLoaded: true, azkar: azkar));
  }

  /// Called on every tap on the beads ring.
  void onTap() {
    if (state.azkar.isEmpty) return;
    emit(
      state.copyWith(
        progress: _incrementCounter(
          current: state.progress,
          azkarCount: state.azkar.length,
        ),
      ),
    );
  }
}
