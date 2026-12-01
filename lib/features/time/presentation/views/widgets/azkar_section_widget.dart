import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/config/routes/route_names.dart';
import 'package:islami/core/shared/widgets/lists/expandable_list_button.dart';
import 'package:islami/core/shared/widgets/shimmer/app_shimmer.dart';
import 'package:islami/core/shared/widgets/states/error_state_view.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/core/utils/helpers/localization_extension.dart';
import 'package:islami/features/time/domain/entities/azkar_category_entity.dart';
import 'package:islami/features/time/presentation/cubit/azkar/azkar_state.dart';
import 'package:islami/features/time/presentation/cubit/azkar/oazkar_cubit.dart';
import 'package:islami/features/time/presentation/views/widgets/azkar_categories_grid.dart';

// [معدّل] تحويل الويدجت لـ StatefulWidget للاحتفاظ بحالة التوسيع (_isExpanded)
class AzkarSectionWidget extends StatefulWidget {
  const AzkarSectionWidget({super.key});

  @override
  State<AzkarSectionWidget> createState() => _AzkarSectionWidgetState();
}

class _AzkarSectionWidgetState extends State<AzkarSectionWidget> {
  // [معدّل] عرض 4 كروت فقط في البداية بدلاً من 10
  static const int _initialVisibleCount = 6;

  // [جديد] حالة التحكم في فتح كل الكروت أو إرجاعها لـ 4
  bool _isExpanded = false;

  void _retry(BuildContext context) {
    context.read<AzkarCubit>().fetchAzkarCategories();
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.azkarSectionHeader,
          style: AppTextStyles.body20.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: AppSizes.size12H),

        BlocBuilder<AzkarCubit, AzkarState>(
          builder: (context, state) {
            if (state is AzkarLoading) {
              return AzkarCategoriesGrid(
                itemCount: 6,
                itemBuilder: (context, index) {
                  return AppShimmer(
                    width: double.infinity,
                    height: double.infinity,
                    borderRadius: BorderRadius.circular(AppSizes.radius20),
                  );
                },
              );
            } else if (state is AzkarLoaded) {
              final allCategories = state.categoriesList;

              final canExpand = allCategories.length > _initialVisibleCount;

              final displayedCategories = _isExpanded || !canExpand
                  ? allCategories
                  : allCategories.take(_initialVisibleCount).toList();

              return Column(
                children: [
                  AzkarCategoriesGrid(
                    itemCount: displayedCategories.length,
                    itemBuilder: (context, index) {
                      final category = displayedCategories[index];
                      return _buildAzkarCard(context, category);
                    },
                  ),

                  if (canExpand)
                    Center(
                      child: ExpandableListButton(
                        showLess: _isExpanded,
                        onPressed: _toggleExpanded,
                      ),
                    ),
                ],
              );
            } else if (state is AzkarError) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: AppSizes.size16H),
                child: ErrorStateView(
                  icon: Icons.menu_book_rounded,
                  message: AppErrorLocalizer.getMessage(context, state.message),
                  retryLabel: l10n.retry,
                  onRetry: () => _retry(context),
                ),
              );
            }
            return const SizedBox();
          },
        ),
        SizedBox(height: AppSizes.size15H),
      ],
    );
  }

  Widget _buildAzkarCard(BuildContext context, AzkarCategoryEntity category) {
    return Material(
      color: AppColors.time3Background,
      borderRadius: BorderRadius.circular(AppSizes.radius20),
      child: InkWell(
        onTap: () {
          context.push(RouteNames.azkar, extra: category.title);
        },
        borderRadius: BorderRadius.circular(AppSizes.radius20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radius20),
            border: Border.all(
              color: AppColors.primary,
              width: AppSizes.size1_5w,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(AppSizes.radius12),
                  child: Image.asset(category.iconPath, fit: BoxFit.contain),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  bottom: AppSizes.size16H,
                  left: AppSizes.size8W,
                  right: AppSizes.size8W,
                ),
                child: Text(
                  context.translateAzkarTitle(category.title),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body16.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
