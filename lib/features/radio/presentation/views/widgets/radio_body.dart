import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/core/shared/widgets/lists/expandable_list.dart';
import 'package:islami/core/shared/widgets/lists/expandable_list_button.dart';
import 'package:islami/core/shared/widgets/refresh/app_refresh_indicator.dart';
import 'package:islami/core/shared/widgets/states/app_loading_view.dart';
import 'package:islami/core/shared/widgets/states/error_state_view.dart';
import 'package:islami/core/shared/widgets/text_fields/custom_search_field.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/features/radio/presentation/cubit/radio_state.dart';
import 'package:islami/features/radio/presentation/views/widgets/radio_item_card.dart';
import 'package:islami/features/radio/presentation/views/widgets/radio_tab_bar.dart';

class RadioListItem {
  final String id;
  final String title;

  const RadioListItem({required this.id, required this.title});
}

class RadioBody extends StatefulWidget {
  const RadioBody({
    super.key,
    required this.selectedTabIndex,
    required this.radioItems,
    required this.radiosStatus,
    required this.reciterItems,
    required this.recitersStatus,
    required this.playingKey,
    required this.isPlayerPlaying,
    required this.mutedKeys,
    this.radiosError,
    this.recitersError,
    this.onRetryRadios,
    this.onRetryReciters,
    this.onTabChanged,
    this.onPlayPressed,
    this.onStopPressed,
    this.onMutePressed,
  });

  final int selectedTabIndex;
  final List<RadioListItem> radioItems;
  final LoadStatus radiosStatus;
  final String? radiosError;
  final List<RadioListItem> reciterItems;
  final LoadStatus recitersStatus;
  final String? recitersError;
  final String? playingKey;
  final bool isPlayerPlaying;
  final Set<String> mutedKeys;
  final VoidCallback? onRetryRadios;
  final VoidCallback? onRetryReciters;
  final ValueChanged<int>? onTabChanged;
  final ValueChanged<String>? onPlayPressed;
  final ValueChanged<String>? onStopPressed;
  final ValueChanged<String>? onMutePressed;

  @override
  State<RadioBody> createState() => _RadioBodyState();
}

class _RadioBodyState extends State<RadioBody> {
  late final PageController _pageController = PageController(
    initialPage: widget.selectedTabIndex,
  );

  late final TextEditingController _searchController = TextEditingController();

  final Map<int, String> _searchQueries = {0: '', 1: ''};

  String get _currentSearchQuery =>
      _searchQueries[widget.selectedTabIndex] ?? '';

  @override
  void didUpdateWidget(covariant RadioBody oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedTabIndex != widget.selectedTabIndex &&
        _pageController.hasClients &&
        _pageController.page?.round() != widget.selectedTabIndex) {
      _pageController.animateToPage(
        widget.selectedTabIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    if (oldWidget.selectedTabIndex != widget.selectedTabIndex) {
      _searchController.text = _currentSearchQuery;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _searchItems(String value) {
    setState(() {
      _searchQueries[widget.selectedTabIndex] = value.trim().toLowerCase();
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _searchQueries[widget.selectedTabIndex] = '';
    });
  }

  List<RadioListItem> _getFilteredItems(List<RadioListItem> items) {
    final query = _currentSearchQuery;

    if (query.isEmpty) {
      return items;
    }

    return items.where((item) {
      return item.title.toLowerCase().contains(query);
    }).toList();
  }

  Widget _buildPage({
    required String storageKey,
    required List<RadioListItem> items,
    required LoadStatus status,
    required String? error,
    required VoidCallback? onRetry,
    required IconData loadingIcon,
  }) {
    final l10n = AppLocalizations.of(context)!;

    if (status == LoadStatus.loading || status == LoadStatus.initial) {
      return AppLoadingView(icon: loadingIcon, mode: AppLoadingMode.content);
    }

    if (status == LoadStatus.failure) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              error ?? l10n.somethingWentWrongTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.body16.copyWith(color: AppColors.white),
            ),
            SizedBox(height: 12.h),
            TextButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      );
    }

    final filteredItems = _getFilteredItems(items);

    return AppRefreshIndicator(
      onRefresh: () async {
        onRetry?.call();
      },
      child: SingleChildScrollView(
        key: PageStorageKey<String>(storageKey),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 10.h),
        child: ExpandableList<RadioListItem>(
          items: filteredItems,
          isSearching: _currentSearchQuery.isNotEmpty,
          initialItemCount: 10,
          pageSize: 10,
          itemBuilder: (context, item) {
            final isCurrent = item.id == widget.playingKey;
            final isPlaying = isCurrent && widget.isPlayerPlaying;
            final isPaused = isCurrent && !widget.isPlayerPlaying;

            return Padding(
              padding: EdgeInsets.only(bottom: 20.h),
              child: RadioItemCard(
                title: item.title,
                isPlaying: isPlaying,
                isPaused: isPaused,
                isMuted: widget.mutedKeys.contains(item.id),
                showWaveform: isPlaying,
                onTap: () {},
                onPlayPressed: () {
                  widget.onPlayPressed?.call(item.id);
                },
                onStopPressed: () {
                  widget.onStopPressed?.call(item.id);
                },
                onMutePressed: () {
                  widget.onMutePressed?.call(item.id);
                },
              ),
            );
          },
          showMoreBuilder: (context, onPressed) {
            return ExpandableListButton(onPressed: onPressed);
          },
          showLessBuilder: (context, onPressed) {
            return ExpandableListButton(onPressed: onPressed, showLess: true);
          },
          emptyState: _currentSearchQuery.isNotEmpty
              ? ErrorStateView(
                  icon: Icons.search_off_rounded,
                  title: l10n.noSearchResultsTitle,
                  message: l10n.noSearchResultsMessage,
                  retryLabel: l10n.retry,
                  onRetry: _clearSearch,
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Opacity(
          opacity: 0.12,
          child: Image.asset(AppAssets.splashBackground, fit: BoxFit.cover),
        ),
        SafeArea(
          child: Column(
            children: [
              const IslamiHeader(small: true),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: RadioTabBar(
                  selectedIndex: widget.selectedTabIndex,
                  onTabChanged: widget.onTabChanged,
                ),
              ),

              SizedBox(height: 16.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: CustomSearchField(
                  controller: _searchController,
                  onChanged: _searchItems,
                  hintText: AppLocalizations.of(context)!.radioSearchHint,
                ),
              ),

              SizedBox(height: 16.h),

              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    widget.onTabChanged?.call(index);
                  },
                  children: [
                    _buildPage(
                      storageKey: 'radios_list',
                      items: widget.radioItems,
                      status: widget.radiosStatus,
                      error: widget.radiosError,
                      onRetry: widget.onRetryRadios,
                      loadingIcon: Icons.radio_rounded,
                    ),

                    _buildPage(
                      storageKey: 'reciters_list',
                      items: widget.reciterItems,
                      status: widget.recitersStatus,
                      error: widget.recitersError,
                      onRetry: widget.onRetryReciters,
                      loadingIcon: Icons.record_voice_over_rounded,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
