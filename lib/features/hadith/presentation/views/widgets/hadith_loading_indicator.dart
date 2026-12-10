import 'package:flutter/material.dart';
import 'package:islami/core/themes/colors/app_colors.dart';

class HadithLoadingIndicator extends StatelessWidget {
  const HadithLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.primary),
    );
  }
}
