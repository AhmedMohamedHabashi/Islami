import 'package:flutter/material.dart';
import 'package:islami/core/themes/colors/app_colors.dart';

class AppRefreshIndicator extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  final Color? color;
  final Color? backgroundColor;
  final ScrollPhysics? physics;

  const AppRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
    this.color,
    this.backgroundColor,
    this.physics,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: color ?? AppColors.primary,
      backgroundColor: backgroundColor ?? AppColors.time3Background,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
