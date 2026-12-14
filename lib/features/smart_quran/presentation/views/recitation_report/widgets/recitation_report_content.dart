import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/config/routes/route_names.dart';
import 'package:islami/core/shared/widgets/snackbars/custom_snack_bar.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';
import '../../../cubit/recitation_report/recitation_report_cubit.dart';
import 'recitation_alert_section.dart';
import 'recitation_guidance_section.dart';
import 'recitation_report_actions.dart';
import 'recitation_report_header.dart';
import 'recitation_status_legend.dart';
import 'recitation_words_panel.dart';

class RecitationReportContent extends StatelessWidget {
  final RecitationReportLoaded state;

  const RecitationReportContent({super.key, required this.state});

  Future<void> _approveResult(
    BuildContext context,
    RecitationReportCubit cubit,
  ) async {
    final isApproved = await cubit.approveResult();

    if (!context.mounted) return;

    if (isApproved) {
      context.go(RouteNames.surahSelectionView);
    } else {
      final l10n = AppLocalizations.of(context)!;

      CustomSnackBar.show(
        context,
        title: l10n.recitationApprovalFailed,
        message: l10n.recitationApprovalFailedMessage,
        icon: Icons.info_outline_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RecitationReportCubit>();

    final alert = state.selectedAlert;
    final selectedWord = state.selectedWord;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Word-by-word analysis
        Container(
          padding: EdgeInsets.all(AppSizes.size14H),
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(AppSizes.radius24),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.08)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const RecitationReportHeader(),
              SizedBox(height: AppSizes.size12H),
              const RecitationStatusLegend(),
              SizedBox(height: AppSizes.size14H),
              RecitationWordsPanel(
                ayahs: state.report.ayahs,
                selectedWordId: state.selectedWordId,
                onWordTap: cubit.selectWord,
              ),
              if (alert != null && selectedWord != null) ...[
                SizedBox(height: AppSizes.size14H),
                RecitationAlertSection(
                  word: selectedWord,
                  alert: alert,
                  playingTarget: state.playingTarget,
                  onPlayTap: cubit.togglePlayback,
                ),
              ],
            ],
          ),
        ),

        SizedBox(height: AppSizes.size20H),

        // AI guidance
        RecitationGuidanceSection(guidance: state.report.guidance),

        SizedBox(height: AppSizes.size20H),

        // Report actions
        RecitationReportActions(
          onApprove: () => _approveResult(context, cubit),
          onRetry: () => context.pop(),
        ),
      ],
    );
  }
}
