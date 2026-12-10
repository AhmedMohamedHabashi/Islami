import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';

/// خلفية صفحة الحديث (صورة القوس الإسلامي الداكنة).
class HadithBackground extends StatelessWidget {
  const HadithBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          AppAssets.hadithBackground,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        child,
      ],
    );
  }
}
