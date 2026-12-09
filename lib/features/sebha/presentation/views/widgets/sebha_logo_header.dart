import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/sebha/presentation/constants/sebha_assets.dart';
import 'package:islami/features/sebha/presentation/constants/sebha_strings.dart';

/// Logo + the verse under it.
class SebhaLogoHeader extends StatelessWidget {
  const SebhaLogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          SebhaAssets.logo,
          width: 240.w,
          errorBuilder: (context, error, stackTrace) => Text(
            SebhaStrings.logoFallback,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 48.sp,
              fontWeight: FontWeight.bold,
              color: SebhaColors.gold,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          SebhaStrings.verse,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'JannaLT',
            fontSize: 32.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
