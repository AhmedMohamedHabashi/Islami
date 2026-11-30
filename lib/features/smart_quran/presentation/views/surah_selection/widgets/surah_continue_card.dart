import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class SurahContinueCard extends StatelessWidget {
  const SurahContinueCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Container(
      padding: EdgeInsets.all(AppSizes.size14W),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(AppSizes.radius16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.55)),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.15),
            blurRadius: AppSizes.icon12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.circle,
                color: AppColors.primary,
                size: AppSizes.icon7,
              ),
              SizedBox(width: AppSizes.size6W),
              Expanded(
                child: Text(
                  l10n.dailyWirdRecitation,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.primary),
                ),
              ),
              _buildBadge(l10n.consecutiveDays(isArabic ? '٧' : '7')),
            ],
          ),
          SizedBox(height: AppSizes.size10H),
          Text(
            l10n.surahAlKahfVerses(
              isArabic ? '١' : '1',
              isArabic ? '١٥' : '15',
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSizes.size14H),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.currentProgress,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.6),
                  ),
                ),
              ),
              Text(
                isArabic ? '٨٥٪' : '85%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.size7H),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radius8),
            child: const LinearProgressIndicator(
              value: 0.85,
              minHeight: 4,
              backgroundColor: AppColors.progressBackground,
              valueColor: AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
          SizedBox(height: AppSizes.size14H),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.play_arrow_rounded, size: AppSizes.icon21),
            label: Text(l10n.continueMemorizationNow),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.black,
              elevation: 0,
              padding: EdgeInsets.symmetric(vertical: AppSizes.size13H),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.size8W,
        vertical: AppSizes.size5H,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.45)),
        borderRadius: BorderRadius.circular(AppSizes.radius20),
      ),
      child: Text(
        text,
        style: AppTextStyles.regular.copyWith(color: AppColors.primary),
      ),
    );
  }
}
