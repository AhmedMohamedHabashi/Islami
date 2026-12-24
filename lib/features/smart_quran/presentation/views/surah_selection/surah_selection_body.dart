import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/routes/route_names.dart';
import 'package:islami/config/di/injection_container.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/bouttons/custom_action_button.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/core/shared/widgets/refresh/app_refresh_indicator.dart';
import 'package:islami/core/shared/widgets/snackbars/custom_snack_bar.dart';
import 'package:islami/core/shared/widgets/states/error_state_view.dart';
import 'package:islami/core/shared/widgets/states/app_loading_view.dart';
import 'package:islami/core/shared/widgets/text_fields/custom_search_field.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/features/daily_wird/presentation/cubit/daily_wird_cubit.dart';
import 'package:islami/features/smart_quran/presentation/common/recitation_args.dart';
import 'package:islami/features/smart_quran/presentation/cubit/surah_selection/smart_quran_cubit.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/ayah_range_selector.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_continue_card.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_filters.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_list_section.dart';

class SurahSelectionBody extends StatefulWidget {
  const SurahSelectionBody({super.key});

  @override
  State<SurahSelectionBody> createState() => _SurahSelectionBodyState();
}

class _SurahSelectionBodyState extends State<SurahSelectionBody> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh(BuildContext context) async {
    await Future.wait([
      context.read<SmartQuranCubit>().loadSurahs(),
      context.read<DailyWirdCubit>().loadDailyWird(),
    ]);
  }

  void _continueDailyWird(BuildContext context) {
    final dailyWirdState = context.read<DailyWirdCubit>().state;
    final smartQuranState = context.read<SmartQuranCubit>().state;

    if (dailyWirdState is! DailyWirdLoaded ||
        smartQuranState is! SmartQuranLoaded) {
      return;
    }

    final wird = dailyWirdState.wird;
    final l10n = AppLocalizations.of(context)!;

    final matchingSurahs = smartQuranState.surahs.where(
      (surah) => surah.number == wird.surahNumber,
    );

    if (matchingSurahs.isEmpty) {
      CustomSnackBar.show(
        context,
        title: l10n.somethingWentWrongTitle,
        message: l10n.selectSurahFirst,
        icon: Icons.menu_book_rounded,
      );
      return;
    }

    final dailyWirdSurah = matchingSurahs.first;

    final hasMatchingSelection =
        smartQuranState.selectedSurah?.number == wird.surahNumber;

    final selectedSurah = hasMatchingSelection
        ? smartQuranState.selectedSurah!
        : dailyWirdSurah;

    final startAyah = hasMatchingSelection
        ? smartQuranState.startAyah
        : wird.startAyah;

    final endAyah = hasMatchingSelection
        ? smartQuranState.endAyah
        : wird.endAyah;

    if (startAyah < 1 ||
        endAyah < startAyah ||
        endAyah > selectedSurah.numberOfAyahs) {
      CustomSnackBar.show(
        context,
        title: l10n.somethingWentWrongTitle,
        message: l10n.selectSurahFirst,
        icon: Icons.menu_book_rounded,
      );
      return;
    }

    if (smartQuranState.selectedMode == 'error' &&
        (selectedSurah.number != 1 || endAyah > 7)) {
      CustomSnackBar.show(
        context,
        title: l10n.somethingWentWrongTitle,
        message: l10n.aiDailyWirdSupportedRange,
        icon: Icons.info_outline_rounded,
      );
      return;
    }

    context.read<SmartQuranCubit>().selectDailyWird(
      wird,
      startAyah: startAyah,
      endAyah: endAyah,
    );

    context.push(
      RouteNames.recitationView,
      extra: RecitationArgs(
        selectedSurah: selectedSurah,
        startAyah: startAyah,
        endAyah: endAyah,
        selectedMode: smartQuranState.selectedMode,
      ),
    );
  }

  void _startRecitation(BuildContext context, SmartQuranLoaded state) {
    final selectedSurah = state.selectedSurah;
    final l10n = AppLocalizations.of(context)!;

    if (selectedSurah == null) {
      CustomSnackBar.show(
        context,
        title: l10n.somethingWentWrongTitle,
        message: l10n.selectSurahFirst,
        icon: Icons.menu_book_rounded,
      );
      return;
    }

    if (state.startAyah < 1 ||
        state.endAyah < state.startAyah ||
        state.endAyah > selectedSurah.numberOfAyahs) {
      CustomSnackBar.show(
        context,
        title: l10n.somethingWentWrongTitle,
        message: l10n.selectSurahFirst,
        icon: Icons.menu_book_rounded,
      );
      return;
    }

    context.push(
      RouteNames.recitationView,
      extra: RecitationArgs(
        selectedSurah: selectedSurah,
        startAyah: state.startAyah,
        endAyah: state.endAyah,
        selectedMode: state.selectedMode,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<SmartQuranCubit>()),
        BlocProvider(create: (_) => sl<DailyWirdCubit>()..loadDailyWird()),
      ],
      child: BlocBuilder<SmartQuranCubit, SmartQuranState>(
        builder: (context, state) {
          final l10n = AppLocalizations.of(context)!;

          if (state is SmartQuranLoading || state is SmartQuranInitial) {
            return const Scaffold(
              backgroundColor: AppColors.primaryBackground,
              body: SafeArea(
                child: AppLoadingView(
                  icon: Icons.menu_book_rounded,
                  mode: AppLoadingMode.fullScreen,
                ),
              ),
            );
          }

          if (state is SmartQuranError) {
            final errorMessage = AppErrorLocalizer.getMessage(
              context,
              state.message,
            );

            return Scaffold(
              backgroundColor: AppColors.primaryBackground,
              body: SafeArea(
                child: ErrorStateView(
                  icon: Icons.menu_book_rounded,
                  message: errorMessage,
                  retryLabel: l10n.retry,
                  onRetry: () {
                    context.read<SmartQuranCubit>().loadSurahs();
                  },
                ),
              ),
            );
          }

          if (state is SmartQuranLoaded) {
            final cubit = context.read<SmartQuranCubit>();

            return Directionality(
              textDirection: l10n.localeName == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: Scaffold(
                backgroundColor: AppColors.primaryBackground,
                body: SafeArea(child: _buildContent(context, state, cubit)),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    SmartQuranLoaded state,
    SmartQuranCubit cubit,
  ) {
    final l10n = AppLocalizations.of(context)!;

    return AppRefreshIndicator(
      onRefresh: () => _onRefresh(context),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: AppSizes.size16W),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const IslamiHeader(small: true),
            SizedBox(height: AppSizes.size12H),
            SurahContinueCard(
              onContinue: () => _continueDailyWird(context),
              surahs: state.surahs,
            ),
            SizedBox(height: AppSizes.size12H),
            CustomSearchField(
              controller: _searchController,
              onChanged: cubit.searchSurahs,
              hintText: l10n.searchSurahHint,
            ),
            SizedBox(height: AppSizes.size12H),
            SurahFilters(
              selectedFilter: state.selectedFilter,
              onFilterChanged: cubit.changeFilter,
            ),
            SizedBox(height: AppSizes.size12H),
            AyahRangeSelector(
              startAyah: state.startAyah,
              endAyah: state.endAyah,
              selectedMode: state.selectedMode,
              onStartAyahChanged: cubit.changeStartAyah,
              onEndAyahChanged: cubit.changeEndAyah,
              onModeChanged: cubit.changeMode,
              maxAyah: state.maxAyah ?? 15,
            ),
            SizedBox(height: AppSizes.size12H),
            SurahListSection(
              surahs: state.filteredSurahs,
              selectedSurah: state.selectedSurah,
              onSurahSelected: cubit.selectSurah,
              isSearching: _searchController.text.trim().isNotEmpty,
            ),
            SizedBox(height: AppSizes.size20H),
            CustomActionButton(
              title: l10n.startRecitation,
              isPrimary: true,
              icon: Icons.mic_rounded,
              onPressed: () => _startRecitation(context, state),
            ),
            SizedBox(height: AppSizes.size20H),
          ],
        ),
      ),
    );
  }
}
