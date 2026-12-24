import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/config/localization/widgets/language_switch.dart';
import 'package:islami/config/routes/route_names.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/core/shared/widgets/lists/expandable_list.dart';
import 'package:islami/core/shared/widgets/lists/expandable_list_button.dart';
import 'package:islami/core/shared/widgets/refresh/app_refresh_indicator.dart';
import 'package:islami/core/shared/widgets/states/app_loading_view.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/features/home/domain/entities/surah_entity.dart';
import 'package:islami/features/home/presentation/cubit/home_cubit.dart';
import 'package:islami/features/home/presentation/views/widgets/home_search_field.dart';
import 'package:islami/features/home/presentation/views/widgets/recent_surahs_section.dart';
import 'package:islami/features/home/presentation/views/widgets/surah_list_item.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          AppAssets.homeBackground,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        ColoredBox(color: AppColors.primaryBackground.withValues(alpha: 0.5)),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return AppRefreshIndicator(
                  onRefresh: () => context.read<HomeCubit>().load(),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(child: _buildHeader(context)),
                      ..._buildContent(context, state),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  void _openSurah(BuildContext context, SurahEntity surah) {
    context.read<HomeCubit>().markSurahOpened(surah);
    context.push(RouteNames.surahDetails, extra: surah);
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            const IslamiHeader(small: true),
            const PositionedDirectional(
              top: 4,
              end: 4,
              child: LanguageSwitch(),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        HomeSearchField(onChanged: context.read<HomeCubit>().search),
        SizedBox(height: 16.h),
      ],
    );
  }

  List<Widget> _buildContent(BuildContext context, HomeState state) {
    if (state.status == HomeStatus.initial ||
        state.status == HomeStatus.loading) {
      return const [
        SliverFillRemaining(
          hasScrollBody: false,
          child: AppLoadingView(
            icon: Icons.menu_book_rounded,
            mode: AppLoadingMode.content,
          ),
        ),
      ];
    }

    if (state.status == HomeStatus.failure) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppErrorLocalizer.getMessage(context, state.errorMessage),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body14.copyWith(color: AppColors.white),
                ),
                TextButton(
                  onPressed: () => context.read<HomeCubit>().load(),
                  child: Text(
                    AppLocalizations.of(context)!.retry,
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }

    final surahs = state.filteredSurahs;

    return [
      if (!state.isSearching)
        SliverToBoxAdapter(
          child: RecentSurahsSection(
            surahs: state.recentSurahs,
            onSurahTap: (surah) => _openSurah(context, surah),
          ),
        ),
      if (!state.isSearching)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: Text(
              AppLocalizations.of(context)!.surahsList,
              style: AppTextStyles.body16.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

      SliverToBoxAdapter(
        child: ExpandableList<SurahEntity>(
          items: surahs,
          isSearching: state.isSearching,
          itemBuilder: (context, surah) {
            final index = surahs.indexOf(surah);

            return SurahListItem(
              surah: surah,
              showDivider: index != surahs.length - 1,
              onTap: () => _openSurah(context, surah),
            );
          },
          emptyState: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: Text(
                AppLocalizations.of(context)!.noMatchingSurahs,
                style: AppTextStyles.body14.copyWith(color: AppColors.white),
              ),
            ),
          ),
          showMoreBuilder: (context, onPressed) {
            return ExpandableListButton(onPressed: onPressed);
          },
          showLessBuilder: (context, onPressed) {
            return ExpandableListButton(onPressed: onPressed, showLess: true);
          },
        ),
      ),
    ];
  }
}
