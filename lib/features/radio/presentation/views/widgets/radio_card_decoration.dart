import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/shared/animations/audio_wave_bars.dart';

class RadioCardDecoration extends StatelessWidget {
  const RadioCardDecoration({super.key, required this.showWaveform});

  final bool showWaveform;

  @override
  Widget build(BuildContext context) {
    if (showWaveform) {
      return IgnorePointer(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // كل عمود: عرضه 2.5 + هامش 1.2 من كل جنب = 4.9
                final count = (constraints.maxWidth / 4.9.w).floor();
                return AudioWaveBars(
                  active: true,
                  color: Colors.black.withValues(alpha: 0.3),
                  bars: count,
                  minHeight: 6,
                  maxHeight: 50,
                );
              },
            ),
          ),
        ),
      );
    }

    return IgnorePointer(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Image.asset(
          AppAssets.radioMask,
          width: double.infinity,
          height: 80.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
