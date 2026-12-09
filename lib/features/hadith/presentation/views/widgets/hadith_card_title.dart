import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/theming/app_fonts.dart';

/// عنوان الكارت («الحديث الأول»).
class HadithCardTitle extends StatelessWidget {
  const HadithCardTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: AppFonts.arabic,
        fontSize: 24.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.darkSurface,
      ),
    );
  }
}
