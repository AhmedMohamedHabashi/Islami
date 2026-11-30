import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'ayah_counter.dart';
import 'recitation_mode_selector.dart';

class AyahRangeSelector extends StatelessWidget {
  final int startAyah;
  final int endAyah;
  final int maxAyah;
  final String selectedMode;

  final ValueChanged<int> onStartAyahChanged;
  final ValueChanged<int> onEndAyahChanged;
  final ValueChanged<String> onModeChanged;

  const AyahRangeSelector({
    super.key,
    required this.startAyah,
    required this.endAyah,
    required this.maxAyah,
    required this.selectedMode,
    required this.onStartAyahChanged,
    required this.onEndAyahChanged,
    required this.onModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(AppSizes.size12W),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(AppSizes.radius14),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.17)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.ayahRangeTitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSizes.size12H),
          Row(
            children: [
              Expanded(
                child: AyahCounter(
                  title: l10n.fromAyah,
                  value: startAyah,
                  minValue: 1,
                  maxValue: maxAyah,
                  onChanged: onStartAyahChanged,
                ),
              ),
              SizedBox(width: AppSizes.size10W),
              Expanded(
                child: AyahCounter(
                  title: l10n.toAyah,
                  value: endAyah,
                  minValue: startAyah,
                  maxValue: maxAyah,
                  onChanged: onEndAyahChanged,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.size14H),
          RecitationModeSelector(
            selectedMode: selectedMode,
            onModeChanged: onModeChanged,
          ),
        ],
      ),
    );
  }
}
