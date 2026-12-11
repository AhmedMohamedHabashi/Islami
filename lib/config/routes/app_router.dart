import 'package:islami/features/sebha/presentation/pages/sebha_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:islami/config/routes/route_names.dart';
import 'package:islami/config/di/injection_container.dart';
import 'package:islami/features/azkar/presentaion/cubit/azkar/azkar_details_cubit.dart';
import 'package:islami/features/azkar/presentaion/views/azkar_details_view.dart';
import 'package:islami/features/azkar/presentaion/views/azkar_view.dart';
import 'package:islami/features/daily_wird/domain/usecases/complete_daily_wird_usecase.dart';
import 'package:islami/features/daily_wird/domain/usecases/get_daily_wird_usecase.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';
import 'package:islami/features/hadith/presentation/cubit/hadith_cubit.dart';
import 'package:islami/features/hadith/presentation/views/hadith_view.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_details_page.dart';
import 'package:islami/features/home/domain/entities/surah_entity.dart';
import 'package:islami/features/home/presentation/views/home_view.dart';
import 'package:islami/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:islami/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:islami/features/onboarding/presentation/views/splash_view.dart';
import 'package:islami/features/radio/presentation/cubit/radio_cubit.dart';
import 'package:islami/features/radio/presentation/views/radio_view.dart';
import 'package:islami/features/radio/presentation/views/widgets/main_layout.dart';
import 'package:islami/features/sebha/presentation/pages/sebha_page.dart';
import 'package:islami/features/smart_quran/domain/entities/recitation_report.dart';
import 'package:islami/features/smart_quran/presentation/common/recitation_args.dart';
import 'package:islami/features/smart_quran/presentation/cubit/recitation_report/recitation_report_cubit.dart';
import 'package:islami/features/smart_quran/presentation/views/recitation/recitation_view.dart';
import 'package:islami/features/smart_quran/presentation/views/recitation_report/recitation_report_view.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/surah_selection_view.dart';
import 'package:islami/features/surah_details/presentation/views/surah_details_page.dart';
import 'package:islami/features/time/presentation/cubit/azkar/oazkar_cubit.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_cubit.dart';
import 'package:islami/features/time/presentation/views/time_view.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: RouteNames.onboarding,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => OnboardingCubit(),
            child: const OnboardingView(),
          );
        },
      ),

      // Bottom Navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainLayout(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.quran,
                builder: (context, state) => const HomeView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.hadith,
                builder: (context, state) => BlocProvider(
                  create: (_) => sl<HadithCubit>()..loadHadiths(),
                  child: const HadithView(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.tasbih,
                builder: (context, state) => const SebhaPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.radio,
                builder: (_, _) => BlocProvider(
                  create: (_) => sl<RadioCubit>(),
                  child: const RadioView(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.time,
                builder: (context, state) {
                  return MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (_) =>
                            sl<PrayerTimesCubit>()..fetchPrayerTimes(),
                      ),
                      BlocProvider(
                        create: (_) => sl<AzkarCubit>()..fetchAzkarCategories(),
                      ),
                    ],
                    child: const TimeView(),
                  );
                },
              ),
            ],
          ),
        ],
      ),

      // Surah Details
      GoRoute(
        path: RouteNames.surahDetails,
        builder: (context, state) {
          final surah = state.extra as SurahEntity;
          return SurahDetailsPage(surah: surah);
        },
      ),

      // Hadith Details
      GoRoute(
        path: RouteNames.hadithDetails,
        builder: (context, state) {
          final hadith = state.extra as HadithEntity;
          return HadithDetailsPage(hadith: hadith);
        },
      ),

      GoRoute(
        path: RouteNames.surahSelectionView,
        builder: (context, state) => const SurahSelectionView(),
      ),
      GoRoute(
        path: RouteNames.recitationView,
        redirect: (context, state) {
          if (state.extra is! RecitationArgs) {
            return RouteNames.surahSelectionView;
          }
          return null;
        },
        builder: (context, state) {
          return RecitationView(args: state.extra as RecitationArgs);
        },
      ),
      GoRoute(
        path: RouteNames.recitationReportView,
        redirect: (context, state) {
          if (state.extra is! RecitationReport) {
            return RouteNames.surahSelectionView;
          }
          return null;
        },
        builder: (context, state) {
          final report = state.extra as RecitationReport;
          return BlocProvider(
            create: (_) => RecitationReportCubit(
              report: report,
              getDailyWirdUseCase: sl<GetDailyWirdUseCase>(),
              completeDailyWirdUseCase: sl<CompleteDailyWirdUseCase>(),
            ),
            child: const RecitationReportView(),
          );
        },
      ),
      GoRoute(
        path: RouteNames.azkar,
        builder: (context, state) {
          final categoryTitle = state.extra as String? ?? '';

          return BlocProvider(
            create: (_) => sl<AzkarDetailsCubit>()..fetchZkars(categoryTitle),
            child: AzkarView(categoryTitle: categoryTitle),
          );
        },
      ),
      GoRoute(
        path: RouteNames.azkardetails,
        builder: (context, state) => const AzkarDetailsView(),
      ),
    ],
  );
}
