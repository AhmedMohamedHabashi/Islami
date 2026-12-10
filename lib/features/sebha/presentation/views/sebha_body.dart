import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/shared/widgets/states/app_loading_view.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/utils/app_sizes.dart';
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
          AppAssets.sebhaBackground,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(color: AppColors.primaryBackground);
          },
        ),
        SafeArea(
          child: Column(
            children: [
              SizedBox(height: AppSizes.size8H),
              const SebhaLogoHeader(),
              SizedBox(height: AppSizes.size8H),
              Expanded(
                child: BlocBuilder<SebhaCubit, SebhaState>(
                  buildWhen: (previous, current) =>
                      previous.isLoaded != current.isLoaded ||
                      previous.currentZekr != current.currentZekr ||
                      previous.progress.counter != current.progress.counter,
                  builder: (context, state) {
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 450),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      child: !state.isLoaded
                          ? const AppLoadingView(
                              key: ValueKey('sebha-loading'),
                              icon: Icons.self_improvement_rounded,
                              mode: AppLoadingMode.content,
                            )
                          : SingleChildScrollView(
                              key: const ValueKey('sebha-content'),
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                children: [
                                  SebhaRing(
                                    zekr: state.currentZekr,
                                    counter: state.progress.counter,
                                    onTap: context.read<SebhaCubit>().onTap,
                                  ),
                                  SizedBox(height: AppSizes.size16H),
                                ],
                              ),
                            ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
