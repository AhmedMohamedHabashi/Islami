import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/config/routes/route_names.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/shared/widgets/content_view/carousel_page_view.dart';
import 'package:islami/core/shared/widgets/content_view/contant_layout.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/core/shared/widgets/shimmer/app_shimmer.dart';
import 'package:islami/core/shared/widgets/states/error_state_view.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/core/utils/functions/arabic_ordinal_function.dart';
import 'package:islami/features/azkar/presentaion/cubit/azkar/azkar_details_cubit.dart';
import 'package:islami/features/azkar/presentaion/cubit/azkar/azkar_details_state.dart';

class AzkarView extends StatelessWidget {
  final String categoryTitle;

  const AzkarView({super.key, required this.categoryTitle});

  void _retry(BuildContext context) {
    context.read<AzkarDetailsCubit>().fetchZkars(categoryTitle);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.azkarBackground, fit: BoxFit.cover),
          ),
          SafeArea(
            child: Column(
              children: [
                const IslamiHeader(small: true),
                Expanded(
                  child: BlocBuilder<AzkarDetailsCubit, AzkarDetailsState>(
                    builder: (context, state) {
                      if (state is AzkarDetailsLoading) {
                        return Column(
                          children: [
                            SizedBox(height: AppSizes.size10H),
                            Expanded(
                              child: CarouselPageView(
                                itemCount: 3,
                                cardHeightFactor: 0.68,
                                horizontalItemPadding: 16.0,
                                itemBuilder: (context, index) {
                                  return AppShimmer(
                                    width: double.infinity,
                                    height: double.infinity,
                                    borderRadius: BorderRadius.circular(
                                      AppSizes.radius20,
                                    ),
                                    baseColor: AppColors.time2Background,
                                    highlightColor: AppColors.semiTransparent,
                                    backgroundColor:
                                        AppColors.ayahCardGradientTop,
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: AppSizes.size20H),
                          ],
                        );
                      } else if (state is AzkarDetailsError) {
                        return ErrorStateView(
                          icon: Icons.menu_book_rounded,
                          message: AppErrorLocalizer.getMessage(
                            context,
                            state.message,
                          ),
                          retryLabel: l10n.retry,
                          onRetry: () => _retry(context),
                        );
                      } else if (state is AzkarDetailsLoaded) {
                        final zkarsList = state.zkarsList;

                        if (zkarsList.isEmpty) {
                          return Center(
                            child: Text(
                              'لا توجد أذكار مضافة حالياً',
                              style: AppTextStyles.body16.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                          );
                        }

                        return ContantLayout(
                          items: zkarsList,
                          getContent: (azkar) => azkar.zekr,
                          onItemTap: (azkar) {
                            int index = zkarsList.indexOf(azkar);

                            String computedTitle =
                                'الذكر ${ArabicOrdinalFunction.getOrdinal(index + 1)}';

                            context.push(
                              RouteNames.azkardetails,
                              extra: {'zekr': azkar, 'title': computedTitle},
                            );
                          },
                          prefixText: 'الذكر',
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
