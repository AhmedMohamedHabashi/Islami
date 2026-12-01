import 'package:flutter/material.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';

class AyahCounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const AyahCounterButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radius6),
      child: Container(
        padding: EdgeInsets.all(AppSizes.size4W),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.35)),
          borderRadius: BorderRadius.circular(AppSizes.radius6),
        ),
        child: Icon(icon, size: AppSizes.icon14, color: AppColors.primary),
      ),
    );
  }
}
