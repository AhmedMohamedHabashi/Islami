import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/bouttons/custom_action_button.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

class CustomBottomSheet extends StatelessWidget {
  final String title;
  final String message;
  final String? buttonText;
  final Widget? content;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isEnabled;
  final String? secondaryButtonText;
  final IconData secondaryIcon;
  final VoidCallback? onSecondaryPressed;

  const CustomBottomSheet({
    super.key,
    required this.title,
    this.message = '',
    this.buttonText,
    this.content,
    this.onPressed,
    this.isEnabled = true,
    this.icon = Icons.info_outline_rounded,
    this.secondaryButtonText,
    this.secondaryIcon = Icons.close_rounded,
    this.onSecondaryPressed,
  });

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String message = '',
    String? buttonText,
    Widget? content,
    IconData icon = Icons.info_outline_rounded,
    VoidCallback? onPressed,
    bool isEnabled = true,
    String? secondaryButtonText,
    IconData secondaryIcon = Icons.close_rounded,
    VoidCallback? onSecondaryPressed,
    bool isScrollControlled = true,
    bool isDismissible = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      backgroundColor: AppColors.transparent,
      barrierColor: AppColors.black.withValues(alpha: 0.65),
      useSafeArea: true,
      builder: (context) {
        return CustomBottomSheet(
          title: title,
          message: message,
          buttonText: buttonText,
          content: content,
          icon: icon,
          onPressed: onPressed,
          isEnabled: isEnabled,
          secondaryButtonText: secondaryButtonText,
          secondaryIcon: secondaryIcon,
          onSecondaryPressed: onSecondaryPressed,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.82,
      ),
      padding: EdgeInsets.fromLTRB(
        AppSizes.size18W,
        AppSizes.size14H,
        AppSizes.size18W,
        AppSizes.size18H,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.ayahCardGradientTop,
            AppColors.ayahCardGradientMiddle,
            AppColors.ayahCardGradientBottom,
          ],
        ),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radius25),
        ),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.35),
          width: AppSizes.size1W,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.3),
            blurRadius: AppSizes.size30W,
            offset: Offset(0, -AppSizes.size8H),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSizes.size42W,
              height: AppSizes.size4H,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(AppSizes.radius10),
              ),
            ),
            SizedBox(height: AppSizes.size18H),
            Container(
              width: AppSizes.size60W,
              height: AppSizes.size60H,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.10),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.35),
                  width: AppSizes.size1_5w,
                ),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: AppSizes.icon34,
              ),
            ),
            SizedBox(height: AppSizes.size10H),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.body18.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: AppSizes.size10H),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: AppSizes.size1H,
                    color: AppColors.primary.withValues(alpha: 0.25),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.size10W),
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    color: AppColors.primary,
                    size: AppSizes.icon16,
                  ),
                ),
                Expanded(
                  child: Container(
                    height: AppSizes.size1H,
                    color: AppColors.primary.withValues(alpha: 0.25),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.size16H),
            Flexible(
              child: SingleChildScrollView(
                child:
                    content ??
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.white.withValues(alpha: 0.8),
                        height: 1.5,
                      ),
                    ),
              ),
            ),
            SizedBox(height: AppSizes.size20H),
            if (secondaryButtonText != null)
              Row(
                children: [
                  Expanded(
                    child: CustomActionButton(
                      title: buttonText ?? l10n.dialogOkButton,
                      icon: Icons.check_rounded,
                      onPressed: onPressed ?? () => context.pop(),
                      isPrimary: true,
                      isEnabled: isEnabled,
                    ),
                  ),
                  SizedBox(width: AppSizes.size8W),
                  Expanded(
                    child: CustomActionButton(
                      title: secondaryButtonText!,
                      icon: secondaryIcon,
                      onPressed: onSecondaryPressed ?? () => context.pop(),
                      isPrimary: false,
                    ),
                  ),
                ],
              )
            else
              CustomActionButton(
                title: buttonText ?? l10n.dialogOkButton,
                icon: Icons.check_rounded,
                onPressed: onPressed ?? () => context.pop(),
                isPrimary: true,
                isEnabled: isEnabled,
              ),
          ],
        ),
      ),
    );
  }
}
