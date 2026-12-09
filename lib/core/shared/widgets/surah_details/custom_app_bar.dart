import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String titleText;

  const CustomAppBar({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.size10W,
        vertical: AppSizes.size7H,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primary),
            onPressed: () => context.pop(),
          ),

          Expanded(
            child: Text(
              titleText,
              textAlign: TextAlign.center,
              style: AppTextStyles.body16.copyWith(
                color: AppColors.primary,
                fontSize: AppSizes.icon20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(width: AppSizes.size35W),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppSizes.size60H);
}
