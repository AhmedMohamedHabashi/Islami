import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/routes/route_names.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/dialogs/custom_info_dialog.dart';
import 'package:islami/core/shared/widgets/refresh/app_refresh_indicator.dart';
import 'package:islami/core/shared/widgets/snackbars/custom_snack_bar.dart';
import 'package:islami/core/shared/widgets/states/app_loading_view.dart';
import 'package:islami/core/shared/widgets/states/recitation_error_view.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/helpers/recitation_help_dialog.dart';
import 'package:islami/features/daily_wird/presentation/cubit/daily_wird_cubit.dart';
import 'package:islami/features/smart_quran/presentation/common/recitation_args.dart';
import 'package:islami/features/smart_quran/presentation/cubit/recitation/recitation_cubit.dart';
import 'package:islami/features/smart_quran/presentation/views/recitation/widgets/recitation_body.dart';

import 'widgets/recording_dynamic_island.dart';

class RecitationViewBody extends StatelessWidget {
  final RecitationArgs args;

  const RecitationViewBody({super.key, required this.args});

  bool _shouldShowBasmala(RecitationLoaded state) {
    final surahNumber = args.selectedSurah.number;
    final firstAyah = state.ayahs.first;

    return surahNumber != 1 && surahNumber != 9 && firstAyah.numberInSurah == 1;
  }

  String _getStatusText(BuildContext context, RecitationLoaded state) {
    final l10n = AppLocalizations.of(context)!;
    final recordingError = state.recordingError;

    if (recordingError != null && recordingError.isNotEmpty) {
      return AppErrorLocalizer.getMessage(context, recordingError);
    }

    return state.isRecording ? l10n.listeningStatus : l10n.readyToRecite;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecitationCubit, RecitationState>(
      builder: (context, state) {
        final l10n = AppLocalizations.of(context)!;

        if (state is RecitationInitial || state is RecitationLoading) {
          return const AppLoadingView(
            icon: Icons.menu_book_rounded,
            mode: AppLoadingMode.fullScreen,
          );
        }

        if (state is RecitationError) {
          return _buildErrorView(context, state);
        }

        if (state is RecitationLoaded) {
          if (state.ayahs.isEmpty) {
            return _buildEmptyAyahsView(context, l10n);
          }

          return _buildLoadedView(context, state, l10n);
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildErrorView(BuildContext context, RecitationError state) {
    final errorMessage = AppErrorLocalizer.getMessage(context, state.message);

    return RecitationErrorView(message: errorMessage, args: args);
  }

  Widget _buildEmptyAyahsView(BuildContext context, AppLocalizations l10n) {
    return RecitationErrorView(message: l10n.noAyahsFound, args: args);
  }

  Widget _buildLoadedView(
    BuildContext context,
    RecitationLoaded state,
    AppLocalizations l10n,
  ) {
    final cubit = context.read<RecitationCubit>();

    return Directionality(
      textDirection: l10n.localeName == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        body: Stack(
          children: [
            SafeArea(
              child: AppRefreshIndicator(
                onRefresh: () async {
                  await cubit.loadAyahs(
                    surahNumber: args.selectedSurah.number,
                    startAyah: args.startAyah,
                    endAyah: args.endAyah,
                  );
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: RecitationBody(
                    surahName: args.selectedSurah.name,
                    ayahInfo:
                        '${l10n.fromAyah} ${args.startAyah} - ${args.endAyah}',
                    duration: state.formattedDuration,
                    ayahs: state.ayahs,
                    currentWordIndex: state.currentWordIndex,
                    showBasmala: _shouldShowBasmala(state),
                    isError: state.recordingError != null,
                    isRecording: state.isRecording,
                    isLoading: false,
                    isEnabled: true,
                    statusText: _getStatusText(context, state),
                    onBack: () => context.pop(),
                    onHelp: () => RecitationHelpDialog.show(context),
                    onMicrophoneTap: () {
                      if (state.isRecording) {
                        cubit.stopListening();
                      } else {
                        cubit.startListening();
                      }
                    },
                    onListen: () {
                      cubit.toggleAyahAudio(
                        surahNumber: args.selectedSurah.number,
                        startAyah: args.startAyah,
                        endAyah: args.endAyah,
                      );
                    },
                    onFinish: () {
                      if (args.selectedMode == 'repetition') {
                        _confirmManualCompletion(context);
                      } else {
                        _finishRecitation(context, cubit);
                      }
                    },
                  ),
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 2,
              left: 0,
              right: 0,
              child: Center(
                child: RecordingDynamicIsland(isRecording: state.isRecording),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmManualCompletion(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => CustomInfoDialog(
        title: l10n.dailyWirdCompleteTitle,
        message: l10n.dailyWirdCompleteMessage,
        icon: Icons.menu_book_rounded,
        buttonText: l10n.confirmCompletion,
        secondaryButtonText: l10n.back,
        onPressed: () => dialogContext.pop(true),
        onSecondaryPressed: () => dialogContext.pop(false),
      ),
    );

    if (confirmed != true || !context.mounted) return;

    await context.read<DailyWirdCubit>().completeDailyWird();

    if (!context.mounted) return;

    final dailyWirdState = context.read<DailyWirdCubit>().state;

    if (dailyWirdState is DailyWirdError) {
      CustomSnackBar.show(
        context,
        title: l10n.somethingWentWrongTitle,
        message: l10n.dailyWirdCompletionError,
        icon: Icons.error_outline_rounded,
      );
      return;
    }

    context.go(RouteNames.surahSelectionView);
  }

  Future<void> _finishRecitation(
    BuildContext context,
    RecitationCubit cubit,
  ) async {
    final l10n = AppLocalizations.of(context)!;

    final loadingDialog = showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AppLoadingView(
          message: l10n.analyzingRecitation,
          icon: Icons.graphic_eq_rounded,
          mode: AppLoadingMode.fullScreen,
        ),
      ),
    );

    final report = await cubit.finishRecitation(
      surahNumber: args.selectedSurah.number,
      surahName: args.selectedSurah.name,
      startAyah: args.startAyah,
      endAyah: args.endAyah,
    );

    if (!context.mounted) return;

    context.pop();
    await loadingDialog;

    if (!context.mounted) return;

    if (report == null) {
      final currentState = cubit.state;

      final recordingError = currentState is RecitationLoaded
          ? currentState.recordingError
          : null;

      final errorMessage = recordingError == null || recordingError.isEmpty
          ? l10n.recitationAnalysisError
          : AppErrorLocalizer.getMessage(context, recordingError);

      CustomSnackBar.show(
        context,
        title: l10n.somethingWentWrongTitle,
        message: errorMessage,
        icon: Icons.error_outline_rounded,
      );

      return;
    }

    context.push(RouteNames.recitationReportView, extra: report);
  }
}
