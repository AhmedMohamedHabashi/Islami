import 'package:flutter/material.dart';
import 'package:islami/core/shared/widgets/lists/expandable_list.dart';
import 'package:islami/core/shared/widgets/lists/expandable_list_button.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/features/smart_quran/domain/entities/surah.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_card.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_empty_state.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_section_title.dart';

class SurahListSection extends StatelessWidget {
  final List<Surah> surahs;
  final Surah? selectedSurah;
  final ValueChanged<Surah> onSurahSelected;
  final bool isSearching;

  const SurahListSection({
    super.key,
    required this.surahs,
    required this.selectedSurah,
    required this.onSurahSelected,
    required this.isSearching,
  });

  @override
  Widget build(BuildContext context) {
    return ExpandableList<Surah>(
      items: surahs,
      isSearching: isSearching,
      initialItemCount: 10,
      pageSize: 10,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SurahSectionTitle(surahCount: surahs.length),
          SizedBox(height: AppSizes.size12H),
        ],
      ),
      emptyState: const SurahEmptyState(),
      itemBuilder: (context, surah) {
        return SurahCard(
          surah: surah,
          isSelected: selectedSurah?.number == surah.number,
          onTap: () => onSurahSelected(surah),
        );
      },
      showMoreBuilder: (context, onPressed) {
        return Padding(
          padding: EdgeInsets.only(top: AppSizes.size12H),
          child: ExpandableListButton(onPressed: onPressed),
        );
      },
      showLessBuilder: (context, onPressed) {
        return Padding(
          padding: EdgeInsets.only(top: AppSizes.size8H),
          child: ExpandableListButton(onPressed: onPressed, showLess: true),
        );
      },
    );
  }
}
