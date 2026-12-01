import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class ExpandableListButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool showLess;

  const ExpandableListButton({
    super.key,
    required this.onPressed,
    this.showLess = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        showLess
            ? Icons.keyboard_arrow_up_rounded
            : Icons.keyboard_arrow_down_rounded,
      ),
      label: Text(showLess ? l10n.showLess : l10n.showMore),
      style: TextButton.styleFrom(
        foregroundColor: showLess
            ? AppColors.primary.withValues(alpha: 0.8)
            : AppColors.primary,
        textStyle: (showLess ? AppTextStyles.body12 : AppTextStyles.body14)
            .copyWith(fontWeight: FontWeight.w600),
        padding: EdgeInsets.symmetric(
          vertical: showLess ? AppSizes.size8H : AppSizes.size12H,
        ),
      ),
    );
  }
}
