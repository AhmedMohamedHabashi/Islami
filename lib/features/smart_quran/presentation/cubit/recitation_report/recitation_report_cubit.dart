import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:islami/features/daily_wird/domain/usecases/complete_daily_wird_usecase.dart';
import 'package:islami/features/daily_wird/domain/usecases/get_daily_wird_usecase.dart';
import '../../../domain/entities/recitation_report.dart';
part 'recitation_report_state.dart';

class RecitationReportCubit extends Cubit<RecitationReportState> {
  final GetDailyWirdUseCase _getDailyWirdUseCase;
  final CompleteDailyWirdUseCase _completeDailyWirdUseCase;

  RecitationReportCubit({
    required RecitationReport report,
    required GetDailyWirdUseCase getDailyWirdUseCase,
    required CompleteDailyWirdUseCase completeDailyWirdUseCase,
  }) : _getDailyWirdUseCase = getDailyWirdUseCase,
       _completeDailyWirdUseCase = completeDailyWirdUseCase,
       super(
         RecitationReportLoaded(
           report: report,
           selectedWordId: report.alerts.isEmpty
               ? null
               : report.alerts.first.wordId,
         ),
       );

  // Select word
  void selectWord(int wordId) {
    final current = state;

    if (current is! RecitationReportLoaded) return;
    if (current.selectedWordId == wordId) return;

    emit(current.withSelectedWord(wordId));

    // TODO: Play selected word audio.
  }

  // Toggle audio playback
  void togglePlayback(RecitationAudioTarget target) {
    final current = state;

    if (current is! RecitationReportLoaded) return;

    emit(
      current.withPlayingTarget(
        current.playingTarget == target ? null : target,
      ),
    );

    // TODO: Connect audio player.
  }

  // Approve result and complete today's daily wird.
  Future<bool> approveResult() async {
    final current = state;

    if (current is! RecitationReportLoaded) return false;

    final report = current.report;

    if (report.ayahs.isEmpty) return false;

    try {
      final wird = await _getDailyWirdUseCase();

      if (wird == null) return false;

      final reportSurahName = report.surahName.trim().toLowerCase();
      final wirdSurahName = wird.surahName.trim().toLowerCase();

      final matchesDailyWird =
          reportSurahName == wirdSurahName &&
          report.startAyah == wird.startAyah &&
          report.endAyah == wird.endAyah;

      if (!matchesDailyWird) return false;

      await _completeDailyWirdUseCase(date: DateTime.now());

      return true;
    } catch (_) {
      return false;
    }
  }

  // Retry recitation
  void retryRecitation() {
    // Navigation will be handled by the UI.
  }
}
