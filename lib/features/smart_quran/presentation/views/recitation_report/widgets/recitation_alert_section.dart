import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/features/smart_quran/presentation/views/recitation_report/widgets/recitation_audio_card.dart';
import '../../../../domain/entities/recitation_report.dart';
import '../../../../domain/enums/recitation_enums.dart';
import '../../../cubit/recitation_report/recitation_report_cubit.dart';

class RecitationAlertSection extends StatelessWidget {
  final RecitationWord word;
  final RecitationWordAlert alert;
  final RecitationAudioTarget? playingTarget;
  final ValueChanged<RecitationAudioTarget> onPlayTap;

  const RecitationAlertSection({
    super.key,
    required this.word,
    required this.alert,
    required this.playingTarget,
    required this.onPlayTap,
  });

  String _getIssueTitle(AppLocalizations l10n) {
    return switch (alert.issueType) {
      RecitationWordIssueType.missing => l10n.recitationMissingWord,
      RecitationWordIssueType.pronunciation =>
        l10n.recitationPronunciationDifference,
    };
  }

  String _getIssueHint(AppLocalizations l10n) {
    return switch (alert.issueType) {
      RecitationWordIssueType.missing => l10n.recitationExpectedWordHint(
        alert.correctText,
      ),
      RecitationWordIssueType.pronunciation =>
        l10n.recitationExpectedAndRecordedHint(
          alert.correctText,
          alert.recordedText,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(AppSizes.size14W),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppSizes.size20W),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: AppSizes.size8W,
                height: AppSizes.size8H,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: AppSizes.size8W),
              Expanded(
                child: Text(
                  l10n.recitationPronunciationAlert(word.text),
                  style: AppTextStyles.body12.copyWith(color: AppColors.white),
                ),
              ),
              Text(
                l10n.recitationAyahNumber(alert.ayahNumber),
                style: AppTextStyles.body12.copyWith(
                  color: AppColors.white.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.size12H),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: RecitationAudioCard(
                    title: l10n.recitationCorrectFace(_getIssueTitle(l10n)),
                    text: alert.correctText,
                    hint: '(${_getIssueHint(l10n)})',
                    isHighlighted: true,
                    isPlaying: playingTarget == RecitationAudioTarget.correct,
                    onPlayTap: () {
                      onPlayTap(RecitationAudioTarget.correct);
                    },
                  ),
                ),
                SizedBox(width: AppSizes.size10W),
                Expanded(
                  child: RecitationAudioCard(
                    title: l10n.recitationRecordedTitle,
                    text: alert.recordedText,
                    isPlaying: playingTarget == RecitationAudioTarget.recorded,
                    onPlayTap: () {
                      onPlayTap(RecitationAudioTarget.recorded);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
