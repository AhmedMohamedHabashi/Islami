import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';

/// صورة المساجد اللي في أسفل الكارت.
class HadithCardFooter extends StatelessWidget {
  const HadithCardFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Image.asset(
          AppAssets.hadithMosques,
          width: double.infinity,
          fit: BoxFit.fitWidth,
          alignment: Alignment.bottomCenter,
        ),
      ),
    );
  }
}
