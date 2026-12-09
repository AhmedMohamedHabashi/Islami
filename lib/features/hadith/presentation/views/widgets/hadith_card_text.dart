import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/theming/app_fonts.dart';

/// نص الحديث + الراوي، قابل للتمرير لو النص طويل.
class HadithCardText extends StatelessWidget {
  const HadithCardText({
    super.key,
    required this.content,
    required this.reference,
  });

  final String content;
  final String reference;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: AppFonts.arabic,
      fontSize: 15.sp,
      fontWeight: FontWeight.bold,
      height: 1.9,
      color: AppColors.darkSurface,
    );

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 70.h),
        child: Text(
          '$content\n$reference',
          textAlign: TextAlign.center,
          style: style,
        ),
      ),
    );
  }
}
