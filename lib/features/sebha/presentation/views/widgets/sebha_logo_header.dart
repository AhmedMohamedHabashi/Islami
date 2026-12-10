import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_strings.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';

class SebhaLogoHeader extends StatelessWidget {
  const SebhaLogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const IslamiHeader(small: true),
        SizedBox(height: AppSizes.size8H),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.size16W),
          child: Text(
            AppStrings.verse,
            textAlign: TextAlign.center,
            style: AppTextStyles.heading1.copyWith(color: AppColors.white),
          ),
        ),
      ],
    );
  }
}
