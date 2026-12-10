import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/config/di/injection_container.dart';
import 'package:islami/config/localization/app_error_localizer.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/states/error_state_view.dart';
import 'package:islami/core/shared/widgets/surah_details/surah_details_view.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/features/home/domain/entities/surah_entity.dart';
import 'package:islami/features/smart_quran/domain/usecases/get_ayahs_usecase.dart';
import 'package:islami/features/surah_details/presentation/cubit/surah_details_cubit.dart';

class SurahDetailsPage extends StatelessWidget {
  final SurahEntity surah;

  const SurahDetailsPage({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SurahDetailsCubit(sl<GetAyahsUseCase>())..load(surah),
      child: _SurahDetailsContent(surah: surah),
    );
  }
}

class _SurahDetailsContent extends StatelessWidget {
  final SurahEntity surah;

  const _SurahDetailsContent({required this.surah});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<SurahDetailsCubit, SurahDetailsState>(
      builder: (context, state) {
        // Same shared screen used by Azkar details: same background,
        // app bar, title and content styling.
        if (state is SurahDetailsLoaded) {
          return SurahDetailsView(
            appBarTitle: surah.nameEn,
            itemTitle: surah.nameAr,
            content: state.content,
          );
        }

        if (state is SurahDetailsError) {
          return SurahDetailsView(
            appBarTitle: surah.nameEn,
            body: ErrorStateView(
              icon: Icons.menu_book_rounded,
              message: AppErrorLocalizer.getMessage(context, state.message),
              retryLabel: l10n.retry,
              onRetry: () => context.read<SurahDetailsCubit>().load(surah),
            ),
          );
        }

        return SurahDetailsView(
          appBarTitle: surah.nameEn,
          body: const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        );
      },
    );
  }
}
