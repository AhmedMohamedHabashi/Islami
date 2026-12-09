import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/theming/app_fonts.dart';

class HadithErrorView extends StatelessWidget {
  const HadithErrorView({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppFonts.arabic,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: onRetry,
            child: Text(
              AppLocalizations.of(context)!.retry,
              style: const TextStyle(
                fontFamily: AppFonts.arabic,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
