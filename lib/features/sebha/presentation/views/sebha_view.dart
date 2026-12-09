import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/config/di/injection_container.dart';
import 'package:islami/features/sebha/presentation/cubit/sebha_cubit.dart';
import 'package:islami/features/sebha/presentation/views/sebha_body.dart';

class SebhaView extends StatelessWidget {
  const SebhaView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SebhaCubit>(
      create: (_) => sl<SebhaCubit>()..load(),
      child: const SebhaBody(),
    );
  }
}
