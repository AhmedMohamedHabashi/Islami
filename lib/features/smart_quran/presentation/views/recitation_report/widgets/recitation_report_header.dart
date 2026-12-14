import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class RecitationReportHeader extends StatelessWidget {
  const RecitationReportHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Icon(
          Icons.diamond_outlined,
          color: AppColors.primary,
          size: AppSizes.icon20,
        ),
        SizedBox(width: AppSizes.size8W),
        Text(
          l10n.recitationWordByWordAnalysis,
          style: AppTextStyles.body14.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        Text(
          l10n.recitationTapWordToListen,
          style: AppTextStyles.body10.copyWith(
            color: AppColors.white.withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}
