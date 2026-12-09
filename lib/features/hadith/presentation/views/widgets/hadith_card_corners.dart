import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/constants/app_assets.dart';

/// زخارف الركنين العلويين للكارت (صورة لكل ركن).
class HadithCardCorners extends StatelessWidget {
  const HadithCardCorners({super.key});

  @override
  Widget build(BuildContext context) {
    final size = 70.w;
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: 6.h,
            left: 6.w,
            child: Image.asset(
              AppAssets.hadithLeftCorner,
              width: size,
              height: size,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 6.h,
            right: 6.w,
            child: Image.asset(
              AppAssets.hadithRightCorner,
              width: size,
              height: size,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
