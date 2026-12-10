import 'package:flutter/material.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class AyahCardText extends StatelessWidget {
  final String ayahText;
  final int currentWordIndex;

  const AyahCardText({
    super.key,
    required this.ayahText,
    this.currentWordIndex = -1,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.start,
      textDirection: TextDirection.rtl,
      text: TextSpan(
        style: AppTextStyles.body24.copyWith(
          color: AppColors.primary,
          height: AppSizes.size1_7H,
        ),
        children: _buildAyahSpans(),
      ),
    );
  }

  List<InlineSpan> _buildAyahSpans() {
    final spans = <InlineSpan>[];

    final tokens = RegExp(r'\s+|﴿[^﴾]*﴾|[^\s]+').allMatches(ayahText);

    var wordIndex = 0;

    for (final token in tokens) {
      final value = token.group(0)!;

      if (value.trim().isEmpty || value.startsWith('﴿')) {
        spans.add(TextSpan(text: value));
        continue;
      }

      if (currentWordIndex >= 0 && wordIndex < currentWordIndex) {
        spans.add(
          TextSpan(
            text: value,
            style: const TextStyle(color: AppColors.missingWord),
          ),
        );
      } else if (wordIndex == currentWordIndex) {
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.size6W),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppSizes.radius12),
                border: Border.all(
                  color: AppColors.primary,
                  width: AppSizes.size1W,
                ),
              ),
              child: Text(
                value,
                style: AppTextStyles.body24.copyWith(
                  color: AppColors.primary,
                  height: AppSizes.size1_8H,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      } else {
        spans.add(TextSpan(text: value));
      }

      wordIndex++;
    }

    return spans;
  }
}
