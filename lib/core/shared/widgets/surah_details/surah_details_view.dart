import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/shared/widgets/surah_details/custom_app_bar.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';

class SurahDetailsView extends StatelessWidget {
  final String appBarTitle;
  final String itemTitle;
  final String content;
  final Widget? body;

  const SurahDetailsView({
    super.key,
    required this.appBarTitle,
    this.itemTitle = '',
    this.content = '',
    this.body,
  });

  @override
  Widget build(BuildContext context) {
    final hasCustomBody = body != null;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.azkardetailsBackground,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                CustomAppBar(titleText: appBarTitle),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: AppSizes.size16W),
                    child: hasCustomBody
                        ? body!
                        : Column(
                            children: [
                              SizedBox(height: AppSizes.size15H),
                              Text(
                                itemTitle,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: AppSizes.icon24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: AppSizes.size25H),
                              Expanded(
                                child: SingleChildScrollView(
                                  physics: const BouncingScrollPhysics(),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: AppSizes.size8W,
                                    ),
                                    child: Text(
                                      content,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: AppColors.primary,
                                        fontSize: AppSizes.icon18,
                                        height: 1.9,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
                SizedBox(height: AppSizes.size16H),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
