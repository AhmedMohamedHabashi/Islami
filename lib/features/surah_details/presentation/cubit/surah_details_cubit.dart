import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/failures.dart';
import 'package:islami/core/utils/functions/ayah_text_formatter.dart';
import 'package:islami/features/home/domain/entities/surah_entity.dart';
import 'package:islami/features/smart_quran/domain/usecases/get_ayahs_usecase.dart';

part 'surah_details_state.dart';

class SurahDetailsCubit extends Cubit<SurahDetailsState> {
  // Reuses the same use case / API call as Smart Quran, so there is no
  // duplicated data layer for fetching ayahs.
  final GetAyahsUseCase getAyahsUseCase;

  SurahDetailsCubit(this.getAyahsUseCase) : super(const SurahDetailsInitial());

  static const String _basmala = 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ';

  Future<void> load(SurahEntity surah) async {
    if (isClosed) return;

    emit(const SurahDetailsLoading());

    try {
      final ayahs = await getAyahsUseCase(
        surahNumber: surah.number,
        startAyah: 1,
        endAyah: surah.versesCount,
      );

      if (isClosed) return;

      if (ayahs.isEmpty) {
        emit(const SurahDetailsError(AppErrors.notFound));
        return;
      }

      // Al-Fatiha: the basmala is ayah 1 itself.
      // At-Tawbah: has no basmala.
      // Others: the API prepends the basmala to ayah 1, so we show it once
      // as a separate line instead.
      final hasSeparateBasmala = surah.number != 1 && surah.number != 9;

      final body = AyahTextFormatter.formatAyahs(
        ayahs: ayahs,
        showBasmala: hasSeparateBasmala,
      );

      emit(
        SurahDetailsLoaded(
          content: hasSeparateBasmala ? '$_basmala\n\n$body' : body,
        ),
      );
    } on Failure catch (failure) {
      if (!isClosed) emit(SurahDetailsError(failure.message));
    } catch (_) {
      if (!isClosed) emit(const SurahDetailsError(AppErrors.unexpectedError));
    }
  }
}
