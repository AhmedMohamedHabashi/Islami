import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/features/hadith/presentation/cubit/hadith_cubit.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_carousel.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_error.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_loading_indicator.dart';

/// محتوى الصفحة: الهيدر فوق وتحته الكروت حسب حالة الـ cubit.
class HadithBody extends StatelessWidget {
  const HadithBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
      child: Column(
        children: [
          // نقصّ جزء بسيط من أعلى الهيدر عشان الكارت ياخد مساحة أطول.
          ClipRect(
            child: Align(
              alignment: Alignment.bottomCenter,
              heightFactor: 0.8,
              child: const IslamiHeader(),
            ),
          ),
          Expanded(
            child: BlocBuilder<HadithCubit, HadithState>(
              builder: (context, state) {
                return switch (state) {
                  HadithInitial() || HadithLoading() =>
                    const HadithLoadingIndicator(),
                  HadithError(:final message) => HadithErrorView(
                    message: AppErrorLocalizer.getMessage(context, message),
                    onRetry: context.read<HadithCubit>().loadHadiths,
                  ),
                  HadithLoaded(:final hadiths, :final currentIndex) =>
                    Padding(
                      padding: EdgeInsets.only(bottom: 6.h),
                      child: HadithCarousel(
                        hadiths: hadiths,
                        initialPage: currentIndex,
                        onPageChanged: context.read<HadithCubit>().changePage,
                      ),
                    ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}
