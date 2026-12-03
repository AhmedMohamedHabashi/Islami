import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class RecitationModeSelector extends StatelessWidget {
  final String selectedMode;
  final ValueChanged<String> onModeChanged;

  const RecitationModeSelector({
    super.key,
    required this.selectedMode,
    required this.onModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.recitationModeTitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.white.withValues(alpha: 0.65),
          ),
        ),
        SizedBox(height: AppSizes.size8H),
        Row(
          children: [
            Expanded(
              child: _buildModeButton(
                text: l10n.repetitionMode,
                selected: selectedMode == 'repetition',
                onTap: () => onModeChanged('repetition'),
              ),
            ),
            SizedBox(width: AppSizes.size8W),
            Expanded(
              child: _buildModeButton(
                text: l10n.errorMode,
                selected: selectedMode == 'error',
                onTap: () => onModeChanged('error'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildModeButton({
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radius8),
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.size7W,
          vertical: AppSizes.size10H,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.radius8),
          border: Border.all(
            color: selected
                ? AppColors.primary
                : AppColors.white.withValues(alpha: 0.2),
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.body12.copyWith(
            color: selected ? AppColors.black : AppColors.white,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
