import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/config/di/injection_container.dart';
import 'package:islami/features/daily_wird/presentation/cubit/daily_wird_cubit.dart';
import 'package:islami/features/smart_quran/presentation/common/recitation_args.dart';
import 'package:islami/features/smart_quran/presentation/cubit/recitation/recitation_cubit.dart';

import 'recitation_view_body.dart';

class RecitationView extends StatelessWidget {
  final RecitationArgs args;

  const RecitationView({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<RecitationCubit>()
            ..loadAyahs(
              surahNumber: args.selectedSurah.number,
              startAyah: args.startAyah,
              endAyah: args.endAyah,
            ),
        ),
        BlocProvider(create: (_) => sl<DailyWirdCubit>()..loadDailyWird()),
      ],
      child: RecitationViewBody(args: args),
    );
  }
}
