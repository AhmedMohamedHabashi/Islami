import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/bottom_sheets/custom_bottom_sheet.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/features/daily_wird/domain/entities/daily_wird_entity.dart';
import 'package:islami/features/daily_wird/presentation/cubit/daily_wird_cubit.dart';
import 'package:islami/features/smart_quran/domain/entities/surah.dart';

class SurahContinueCard extends StatelessWidget {
  const SurahContinueCard({
    super.key,
    required this.onContinue,
    required this.surahs,
  });

  final VoidCallback onContinue;
  final List<Surah> surahs;

  Future<void> _showSetupBottomSheet(
    BuildContext context,
    DailyWirdEntity? currentWird,
  ) async {
    if (surahs.isEmpty) return;

    final cubit = context.read<DailyWirdCubit>();

    Surah selectedSurah = surahs.first;

    if (currentWird != null) {
      for (final surah in surahs) {
        if (surah.number == currentWird.surahNumber) {
          selectedSurah = surah;
          break;
        }
      }
    }

    int startAyah = currentWird?.startAyah ?? 1;
    int endAyah =
        currentWird?.endAyah ??
        (selectedSurah.numberOfAyahs < 15 ? selectedSurah.numberOfAyahs : 15);

    if (startAyah > selectedSurah.numberOfAyahs) {
      startAyah = 1;
    }

    if (endAyah > selectedSurah.numberOfAyahs || endAyah < startAyah) {
      endAyah = selectedSurah.numberOfAyahs < 15
          ? selectedSurah.numberOfAyahs
          : 15;
    }

    await CustomBottomSheet.show<void>(
      context: context,
      title: AppLocalizations.of(context)!.setDailyWird,
      icon: Icons.menu_book_rounded,
      buttonText: AppLocalizations.of(context)!.setDailyWird,
      content: StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          final inputDecoration = InputDecoration(
            filled: true,
            fillColor: AppColors.darkSurface,
            labelStyle: AppTextStyles.body14.copyWith(color: AppColors.primary),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.radius12),
              borderSide: BorderSide(
                color: AppColors.primary.withValues(alpha: 0.35),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.radius12),
              borderSide: BorderSide(
                color: AppColors.primary,
                width: AppSizes.size1_5w,
              ),
            ),
          );

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<Surah>(
                initialValue: selectedSurah,
                isExpanded: true,
                dropdownColor: AppColors.darkSurface,
                style: AppTextStyles.body14.copyWith(color: AppColors.white),
                decoration: inputDecoration.copyWith(labelText: 'Surah'),
                iconEnabledColor: AppColors.primary,
                items: surahs.map((surah) {
                  return DropdownMenuItem<Surah>(
                    value: surah,
                    child: Text(
                      '${surah.number}. ${surah.name}',
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (surah) {
                  if (surah == null) return;

                  setSheetState(() {
                    selectedSurah = surah;
                    startAyah = 1;
                    endAyah = surah.numberOfAyahs < 15
                        ? surah.numberOfAyahs
                        : 15;
                  });
                },
              ),
              SizedBox(height: AppSizes.size16H),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: startAyah,
                      isExpanded: true,
                      dropdownColor: AppColors.darkSurface,
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.white,
                      ),
                      decoration: inputDecoration.copyWith(
                        labelText: 'Start Ayah',
                      ),
                      iconEnabledColor: AppColors.primary,
                      items: List.generate(
                        selectedSurah.numberOfAyahs,
                        (index) => DropdownMenuItem<int>(
                          value: index + 1,
                          child: Text('${index + 1}'),
                        ),
                      ),
                      onChanged: (value) {
                        if (value == null) return;

                        setSheetState(() {
                          startAyah = value;

                          if (endAyah < startAyah) {
                            endAyah = startAyah;
                          }
                        });
                      },
                    ),
                  ),
                  SizedBox(width: AppSizes.size12W),
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: endAyah,
                      isExpanded: true,
                      dropdownColor: AppColors.darkSurface,
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.white,
                      ),
                      decoration: inputDecoration.copyWith(
                        labelText: 'End Ayah',
                      ),
                      iconEnabledColor: AppColors.primary,
                      items: List.generate(
                        selectedSurah.numberOfAyahs - startAyah + 1,
                        (index) => DropdownMenuItem<int>(
                          value: startAyah + index,
                          child: Text('${startAyah + index}'),
                        ),
                      ),
                      onChanged: (value) {
                        if (value == null) return;

                        setSheetState(() {
                          endAyah = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
      onPressed: () async {
        final isSameWird =
            currentWird != null &&
            currentWird.surahNumber == selectedSurah.number &&
            currentWird.startAyah == startAyah &&
            currentWird.endAyah == endAyah;

        final wird = DailyWirdEntity(
          surahNumber: selectedSurah.number,
          surahName: selectedSurah.name,
          startAyah: startAyah,
          endAyah: endAyah,
          completedDates: isSameWird ? currentWird.completedDates : const [],
        );

        await cubit.saveDailyWird(wird);

        if (context.mounted) {
          Navigator.of(context).pop();
        }
      },
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.size16W),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.ayahCardGradientTop,
            AppColors.ayahCardGradientMiddle,
            AppColors.ayahCardGradientBottom,
          ],
        ),
        borderRadius: BorderRadius.circular(AppSizes.radius16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.35),
          width: AppSizes.size1W,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.2),
            blurRadius: AppSizes.size12W,
            offset: Offset(0, AppSizes.size4H),
          ),
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<DailyWirdCubit, DailyWirdState>(
      builder: (context, state) {
        if (state is DailyWirdLoading || state is DailyWirdInitial) {
          return _buildCard(
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.size20W),
                child: const CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              ),
            ),
          );
        }

        if (state is DailyWirdError) {
          return _buildCard(
            child: Text(
              state.message,
              style: AppTextStyles.body14.copyWith(color: AppColors.white),
            ),
          );
        }

        if (state is DailyWirdEmpty) {
          return _buildCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.dailyWirdRecitation,
                  style: AppTextStyles.body18.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: AppSizes.size8H),
                Text(
                  l10n.noDailyWird,
                  style: AppTextStyles.body14.copyWith(color: AppColors.white),
                ),
                SizedBox(height: AppSizes.size12H),
                _buildPrimaryButton(
                  title: l10n.setDailyWird,
                  onPressed: () => _showSetupBottomSheet(context, null),
                ),
              ],
            ),
          );
        }

        if (state is DailyWirdLoaded) {
          final wird = state.wird;
          final isCompleted = wird.isCompletedToday;

          final matchingSurahs = surahs
              .where((item) => item.number == wird.surahNumber)
              .toList();

          final surahName = matchingSurahs.isNotEmpty
              ? matchingSurahs.first.englishName
              : wird.surahName;

          final progress = isCompleted ? 1.0 : 0.0;

          return _buildCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.dailyWirdRecitation,
                        style: AppTextStyles.body18.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.local_fire_department_rounded,
                      color: AppColors.primary,
                      size: AppSizes.icon20,
                    ),
                    SizedBox(width: AppSizes.size4W),
                    Text(
                      l10n.consecutiveDays(wird.currentStreak.toString()),
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.size12H),
                Text(
                  l10n.surahVerses(
                    surahName,
                    wird.startAyah.toString(),
                    wird.endAyah.toString(),
                  ),
                  style: AppTextStyles.body14.copyWith(color: AppColors.white),
                ),
                SizedBox(height: AppSizes.size12H),
                Text(
                  l10n.currentProgress,
                  style: AppTextStyles.body14.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: AppSizes.size8H),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: AppSizes.size6H,
                    backgroundColor: AppColors.progressBackground,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.size8H),
                Text(
                  isCompleted ? l10n.completedToday : l10n.notCompletedToday,
                  style: AppTextStyles.body14.copyWith(
                    color: isCompleted ? AppColors.primary : AppColors.white,
                  ),
                ),
                SizedBox(height: AppSizes.size12H),
                _buildPrimaryButton(
                  title: l10n.continueMemorizationNow,
                  onPressed: onContinue,
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => _showSetupBottomSheet(context, wird),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                    ),
                    child: Text(
                      l10n.setDailyWird,
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildPrimaryButton({
    required String title,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: AppSizes.size48H,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radius12),
          ),
        ),
        child: Text(
          title,
          style: AppTextStyles.body14.copyWith(
            color: AppColors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
