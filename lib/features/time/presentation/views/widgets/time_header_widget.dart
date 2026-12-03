import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/shimmer/app_shimmer.dart';
import 'package:islami/core/shared/widgets/states/error_state_view.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/core/utils/helpers/localization_extension.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_cubit.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_state.dart';
import 'package:islami/features/time/presentation/views/widgets/header_curve_clipper.dart';
import 'prayer_times_list_widget.dart';

class TimeHeaderWidget extends StatefulWidget {
  const TimeHeaderWidget({super.key});

  @override
  State<TimeHeaderWidget> createState() => _TimeHeaderWidgetState();
}

class _TimeHeaderWidgetState extends State<TimeHeaderWidget> {
  void _retry(BuildContext context) {
    context.read<PrayerTimesCubit>().fetchPrayerTimes();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<PrayerTimesCubit, PrayerTimesState>(
      builder: (context, state) {
        if (state is PrayerTimesLoading) {
          return AppShimmer(
            width: double.infinity,
            height: AppSizes.size220H + AppSizes.size30H,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppSizes.radius30),
              topRight: Radius.circular(AppSizes.radius30),
              bottomLeft: Radius.circular(AppSizes.radius40),
              bottomRight: Radius.circular(AppSizes.radius40),
            ),
          );
        }
        if (state is PrayerTimesError) {
          return ErrorStateView(
            icon: Icons.menu_book_rounded,
            message: AppErrorLocalizer.getMessage(context, state.message),
            retryLabel: l10n.retry,
            onRetry: () => _retry(context),
          );
        }

        if (state is! PrayerTimesLoaded) {
          return const SizedBox.shrink();
        }

        final String formattedGregorianDate = context.formatGregorianDate(
          state.headerData.gregorianDate,
        );
        final String dayName = context.formatDayName(
          state.headerData.gregorianDate,
        );
        final String formattedHijriDate = context.formatHijriDate(
          state.headerData.hijriDay,
          state.headerData.hijriMonth,
          state.headerData.hijriYear,
        );

        final String rawNextPrayerTime = state.headerData.nextPrayTime;
        DateTime parsedNextTime;
        try {
          parsedNextTime = DateFormat('hh:mm a').parse(rawNextPrayerTime);
        } catch (e) {
          parsedNextTime = DateTime(2024, 1, 1, 12, 0);
        }
        final String translatedNextPrayerTime = context.formatTime(
          parsedNextTime,
        );

        final prayerCubit = context.read<PrayerTimesCubit>();
        final bool isMuted = prayerCubit.isMuted;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.timeBackground,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppSizes.radius30),
              topRight: Radius.circular(AppSizes.radius30),
              bottomLeft: Radius.circular(AppSizes.radius40),
              bottomRight: Radius.circular(AppSizes.radius40),
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: AppSizes.size12H,
                left: AppSizes.size10W,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    formattedGregorianDate,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: AppSizes.size12H,
                right: AppSizes.size10W,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    formattedHijriDate,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              ClipPath(
                clipper: HeaderCurveClipper(),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(AppSizes.radius40),
                      bottomRight: Radius.circular(AppSizes.radius40),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: AppSizes.size10H),
                      Text(
                        l10n.prayTimeHeader,
                        style: AppTextStyles.body14.copyWith(
                          color: AppColors.black.withOpacity(0.7),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSizes.size2H),
                      Text(
                        dayName,
                        style: AppTextStyles.body20.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: AppSizes.size16H),

                      PrayerTimesListWidget(prayersList: state.prayersList),

                      SizedBox(height: AppSizes.size14H),

                      Padding(
                        padding: EdgeInsets.only(
                          bottom: AppSizes.size16H,
                          left: AppSizes.size24W,
                          right: AppSizes.size24W,
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Center(
                              child: RichText(
                                textDirection: Directionality.of(context),
                                text: TextSpan(
                                  text: '${l10n.nextPray} - ',
                                  style: AppTextStyles.body16.copyWith(
                                    color: AppColors.black,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: translatedNextPrayerTime,
                                      style: AppTextStyles.body16.copyWith(
                                        color: AppColors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              child: GestureDetector(
                                onTap: () {
                                  prayerCubit.toggleMuteSound();
                                },
                                child: Icon(
                                  isMuted
                                      ? Icons.volume_off_rounded
                                      : Icons.volume_up_rounded,
                                  color: AppColors.black,
                                  size: AppSizes.icon30,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
