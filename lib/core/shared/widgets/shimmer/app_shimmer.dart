import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:islami/core/themes/colors/app_colors.dart';

class AppShimmer extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadiusGeometry borderRadius;
  final Color? baseColor;
  final Color? highlightColor;
  final Color? backgroundColor;

  const AppShimmer({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
    this.baseColor,
    this.highlightColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor ?? AppColors.primaryBackground,
      highlightColor: highlightColor ?? AppColors.timeBackground,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.timeBackground,
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}
