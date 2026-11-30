import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';

class SurahSectionTitle extends StatelessWidget {
  final int surahCount;

  const SurahSectionTitle({super.key, required this.surahCount});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Icon(
          Icons.auto_stories,
          color: AppColors.primary,
          size: AppSizes.icon18,
        ),
        SizedBox(width: AppSizes.size7W),
        Expanded(
          child: Text(
            l10n.quranSurahsTitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          l10n.surahCount(surahCount),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.white.withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}
