import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/core/shared/widgets/states/app_loading_view.dart';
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
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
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

    return ListView.separated(
      key: PageStorageKey<String>(storageKey),
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 10.h),
      itemCount: items.length,
      separatorBuilder: (_, _) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final item = items[index];
        final isCurrent = item.id == widget.playingKey;
        final isPlaying = isCurrent && widget.isPlayerPlaying;
        final isPaused = isCurrent && !widget.isPlayerPlaying;

        return RadioItemCard(
          title: item.title,
          isPlaying: isPlaying,
          isPaused: isPaused,
          isMuted: widget.mutedKeys.contains(item.id),
          showWaveform: isPlaying,
          onTap: () {},
          onPlayPressed: () => widget.onPlayPressed?.call(item.id),
          onStopPressed: () => widget.onStopPressed?.call(item.id),
          onMutePressed: () => widget.onMutePressed?.call(item.id),
        );
      },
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
              SizedBox(height: 20.h),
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
