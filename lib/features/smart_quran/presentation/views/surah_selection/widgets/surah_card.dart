import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/features/smart_quran/domain/entities/surah.dart';

class SurahCard extends StatelessWidget {
  final Surah surah;
  final bool isSelected;
  final VoidCallback onTap;

  const SurahCard({
    super.key,
    required this.surah,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final int progress = surah.progress;
    final String surahName = surah.name;
    final String surahType = surah.typeArabic;
    final String verses = surah.numberOfAyahs.toString();

    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.size10H),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radius12),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(AppSizes.size12W),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.10)
                : AppColors.black.withValues(alpha: 0.22),
            borderRadius: BorderRadius.circular(AppSizes.radius12),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.white.withValues(alpha: 0.13),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: AppSizes.size42W,
                height: AppSizes.size42H,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(AppSizes.radius10),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  '${surah.number}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: AppSizes.size12W),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      surahName,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: AppSizes.size5H),
                    Text(
                      '$surahType • ${l10n.ayahCount(verses)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.white.withValues(alpha: 0.55),
                      ),
                    ),
                    if (progress > 0) ...[
                      SizedBox(height: AppSizes.size8H),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppSizes.radius5),
                        child: LinearProgressIndicator(
                          value: progress / 100,
                          minHeight: 3,
                          backgroundColor: AppColors.white.withValues(
                            alpha: 0.1,
                          ),
                          valueColor: const AlwaysStoppedAnimation(
                            AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: AppSizes.size8W),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (isSelected)
                    Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                      size: AppSizes.icon20,
                    )
                  else
                    Text(
                      progress > 0 ? '$progress٪' : l10n.notStartedYet,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  SizedBox(height: AppSizes.size5H),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.primary.withValues(alpha: 0.8),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
