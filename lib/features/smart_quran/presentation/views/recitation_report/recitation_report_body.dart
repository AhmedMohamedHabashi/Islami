import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/app_bar/custom_app_bar.dart';
import 'package:islami/core/shared/widgets/dialogs/custom_info_dialog.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';

import '../../cubit/recitation_report/recitation_report_cubit.dart';
import 'widgets/recitation_report_content.dart';
import 'widgets/report_summary_card.dart';

class RecitationReportBody extends StatelessWidget {
  const RecitationReportBody({super.key});

  String _formatNumber(int number, AppLocalizations l10n) {
    final input = number.toString();

    if (l10n.localeName != 'ar') return input;

    const english = '0123456789';
    const arabic = '٠١٢٣٤٥٦٧٨٩';

    var result = input;

    for (var i = 0; i < english.length; i++) {
      result = result.replaceAll(english[i], arabic[i]);
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: BlocBuilder<RecitationReportCubit, RecitationReportState>(
          builder: (context, state) {
            if (state is! RecitationReportLoaded) {
              return const SizedBox.shrink();
            }

            final report = state.report;

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.size16W),
              child: Column(
                children: [
                  CustomAppBar(
                    title: l10n.recitationReportTitle,
                    subtitle: l10n.surahVerses(
                      report.surahName,
                      _formatNumber(report.startAyah, l10n),
                      _formatNumber(report.endAyah, l10n),
                    ),
                    onHelp: () => _showReportHelp(context),
                  ),
                  SizedBox(height: AppSizes.size16H),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(bottom: AppSizes.size24H),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ReportSummaryCard(report: report),
                          SizedBox(height: AppSizes.size20H),
                          RecitationReportContent(state: state),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showReportHelp(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return CustomInfoDialog(
          title: l10n.recitationReportHelpTitle,
          message: l10n.recitationReportHelpMessage,
        );
      },
    );
  }
}
