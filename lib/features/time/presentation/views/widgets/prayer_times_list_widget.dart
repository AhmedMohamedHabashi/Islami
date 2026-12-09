import 'package:flutter/material.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/core/utils/helpers/localization_extension.dart';
import 'package:islami/features/time/domain/entities/prayer_time_entity.dart';

class PrayerTimesListWidget extends StatefulWidget {
  final List<PrayerTimeEntity> prayersList;

  const PrayerTimesListWidget({super.key, required this.prayersList});

  @override
  State<PrayerTimesListWidget> createState() => _PrayerTimesListWidgetState();
}

class _PrayerTimesListWidgetState extends State<PrayerTimesListWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToNextPrayer();
    });
  }

  @override
  void didUpdateWidget(covariant PrayerTimesListWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.prayersList != widget.prayersList) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToNextPrayer();
      });
    }
  }

  void _scrollToNextPrayer() {
    if (widget.prayersList.isEmpty) return;

    int nextIndex = widget.prayersList.indexWhere((prayer) => prayer.isNext);
    if (nextIndex != -1) {
      double itemWidth = AppSizes.size90W;
      double screenWidth = MediaQuery.of(context).size.width;

      double targetOffset =
          (nextIndex * itemWidth) - (screenWidth / 2) + (itemWidth / 2);
      if (targetOffset < 0) targetOffset = 0;

      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          targetOffset,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.prayersList.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: AppSizes.size150H,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSizes.size12W),
        itemCount: widget.prayersList.length,
        itemBuilder: (context, index) {
          final prayer = widget.prayersList[index];
          final bool isNext = prayer.isNext;

          final timeParts = prayer.time.split(' ');

          final translatedTime = context.formatTime(
            DateTime(
              2024,
              1,
              1,
              int.parse(timeParts[0].split(':')[0]),
              int.parse(timeParts[0].split(':')[1]),
            ),
          );
          final translatedParts = translatedTime.split(' ');

          final String timeOnly = translatedParts.isNotEmpty
              ? translatedParts[0]
              : translatedTime;
          final String periodOnly = translatedParts.length > 1
              ? translatedParts[1]
              : '';

          return Align(
            alignment: Alignment.center,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isNext ? AppSizes.size104W : AppSizes.size86W,
              height: isNext ? AppSizes.size128H : AppSizes.size106H,
              margin: EdgeInsets.symmetric(horizontal: AppSizes.size4W),
              padding: EdgeInsets.symmetric(
                vertical: AppSizes.size10H,
                horizontal: AppSizes.size6W,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSizes.radius20),
                gradient: LinearGradient(
                  begin: const Alignment(-0.88, -0.47),
                  end: const Alignment(0.88, 0.47),
                  colors: [
                    AppColors.time3Background,
                    AppColors.time2Background,
                  ],
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    context.translatePrayerName(prayer.name),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.white,
                      fontSize: isNext ? AppSizes.icon16 : AppSizes.icon14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: AppSizes.size8H),
                  Text(
                    timeOnly,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.heading1.copyWith(
                      color: AppColors.white,
                      fontSize: isNext ? AppSizes.icon32 : AppSizes.icon24,
                      fontWeight: FontWeight.bold,
                      height: 1.0,
                    ),
                  ),
                  SizedBox(height: AppSizes.size8H),
                  Text(
                    periodOnly,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body12.copyWith(
                      color: AppColors.white,
                      fontSize: isNext ? AppSizes.icon16 : AppSizes.icon14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
