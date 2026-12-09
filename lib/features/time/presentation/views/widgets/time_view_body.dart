import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/shared/widgets/refresh/app_refresh_indicator.dart';
import 'package:islami/core/shared/widgets/states/error_state_view.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/features/time/presentation/cubit/azkar/azkar_state.dart';
import 'package:islami/features/time/presentation/cubit/azkar/oazkar_cubit.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_cubit.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_state.dart';
import 'package:islami/features/time/presentation/views/widgets/azkar_section_widget.dart';
import 'package:islami/features/time/presentation/views/widgets/time_header_widget.dart';

class TimeViewBody extends StatelessWidget {
  const TimeViewBody({super.key});

  bool _isNoInternetError(String message) =>
      message == AppErrors.networkError ||
      message.toLowerCase().contains('internet') ||
      message.contains('إنترنت');

  Future<void> _reloadBoth(BuildContext context) async {
    final prayerCubit = context.read<PrayerTimesCubit>();
    final azkarCubit = context.read<AzkarCubit>();
    await Future.wait([
      prayerCubit.fetchPrayerTimes(),
      azkarCubit.fetchAzkarCategories(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<PrayerTimesCubit, PrayerTimesState>(
      builder: (context, prayerState) {
        return BlocBuilder<AzkarCubit, AzkarState>(
          builder: (context, azkarState) {
            final prayerNoNet =
                prayerState is PrayerTimesError &&
                _isNoInternetError(prayerState.message);
            final azkarNoNet =
                azkarState is AzkarError &&
                _isNoInternetError(azkarState.message);

            final Widget content = (prayerNoNet || azkarNoNet)
                ? SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.72,
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.size20W,
                        ),
                        child: ErrorStateView(
                          icon: Icons.menu_book_rounded,
                          message: AppErrorLocalizer.getMessage(
                            context,
                            prayerNoNet
                                ? prayerState.message
                                : (azkarState as AzkarError).message,
                          ),
                          retryLabel: l10n.retry,
                          onRetry: () => _reloadBoth(context),
                        ),
                      ),
                    ),
                  )
                : Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSizes.size20W),
                    child: Column(
                      children: [
                        const TimeHeaderWidget(),
                        SizedBox(height: AppSizes.size20H),
                        const AzkarSectionWidget(),
                      ],
                    ),
                  );

            return AppRefreshIndicator(
              onRefresh: () => _reloadBoth(context),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                child: content,
              ),
            );
          },
        );
      },
    );
  }
}
