import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/sebha/presentation/constants/sebha_assets.dart';
import 'package:islami/features/sebha/presentation/cubit/sebha_cubit.dart';
import 'package:islami/features/sebha/presentation/cubit/sebha_state.dart';
import 'package:islami/features/sebha/presentation/views/widgets/sebha_logo_header.dart';
import 'package:islami/features/sebha/presentation/views/widgets/sebha_ring.dart';

class SebhaBody extends StatelessWidget {
  const SebhaBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          SebhaAssets.background,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              Container(color: SebhaColors.background),
        ),
        SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 8.h),
                const SebhaLogoHeader(),
                SizedBox(height: 8.h),
                BlocBuilder<SebhaCubit, SebhaState>(
                  builder: (context, state) {
                    if (!state.isLoaded) {
                      return const Padding(
                        padding: EdgeInsets.all(48),
                        child: CircularProgressIndicator(
                          color: SebhaColors.gold,
                        ),
                      );
                    }
                    return SebhaRing(
                      zekr: state.currentZekr,
                      counter: state.progress.counter,
                      onTap: context.read<SebhaCubit>().onTap,
                    );
                  },
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
