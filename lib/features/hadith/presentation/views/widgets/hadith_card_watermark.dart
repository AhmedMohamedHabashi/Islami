import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/themes/colors/app_colors.dart';

/// صورة المسجد والمصحف الباهتة في منتصف خلفية الكارت (زي الصورة).
class HadithCardWatermark extends StatelessWidget {
  const HadithCardWatermark({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Align(
        alignment: const Alignment(0, 0.25),
        child: Opacity(
          opacity: 0.22,
          child: Image.asset(
            AppAssets.onboarding2,
            width: 270.w,
            fit: BoxFit.contain,
            cacheWidth: 700,
            color: AppColors.cardWatermark,
            colorBlendMode: BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
