import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class AyahEndMarker extends StatelessWidget {
  final int ayahNumber;

  const AyahEndMarker({super.key, required this.ayahNumber});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: AppSizes.size30W,
      height: AppSizes.size30H,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.7)),
      ),
      child: Text(
        _formatNumber(ayahNumber, l10n),
        style: AppTextStyles.body12.copyWith(color: AppColors.primary),
      ),
    );
  }

  static String _formatNumber(int number, AppLocalizations l10n) {
    if (l10n.localeName != 'ar') {
      return number.toString();
    }

    const digits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

    return number
        .toString()
        .split('')
        .map((digit) => digits[int.parse(digit)])
        .join();
  }
}
