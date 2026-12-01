import 'package:flutter/material.dart';
import 'package:islami/config/localization/l10n/app_localizations.dart';
import 'package:islami/core/shared/widgets/bouttons/custom_action_button.dart';
import 'package:islami/core/shared/widgets/header/islami_header.dart';
import 'package:islami/core/shared/widgets/text_fields/custom_search_field.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/features/smart_quran/domain/entities/surah.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/ayah_range_selector.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_continue_card.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_filters.dart';
import 'package:islami/features/smart_quran/presentation/views/surah_selection/widgets/surah_list_section.dart';

class SurahSelectionBody extends StatelessWidget {
  const SurahSelectionBody({
    super.key,
    required this.searchController,
    required this.surahs,
    required this.selectedFilter,
    required this.selectedMode,
    required this.startAyah,
    required this.endAyah,
    required this.onSearchChanged,
    required this.onFilterChanged,
    required this.onStartAyahChanged,
    required this.onEndAyahChanged,
    required this.onModeChanged,
    required this.onStartRecitation,
    required this.selectedSurah,
    required this.onSurahSelected,
    required this.maxAyah,
  });

  final TextEditingController searchController;
  final List<Surah> surahs;

  final Surah? selectedSurah;
  final ValueChanged<Surah> onSurahSelected;

  final String selectedFilter;
  final String selectedMode;

  final int startAyah;
  final int endAyah;
  final int maxAyah;

  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onFilterChanged;
  final ValueChanged<int> onStartAyahChanged;
  final ValueChanged<int> onEndAyahChanged;
  final ValueChanged<String> onModeChanged;
  final VoidCallback onStartRecitation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.size16W),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const IslamiHeader(small: true),
          SizedBox(height: AppSizes.size12H),

          const SurahContinueCard(),
          SizedBox(height: AppSizes.size12H),

          _buildSearchField(l10n.searchSurahHint),
          SizedBox(height: AppSizes.size12H),

          SurahFilters(
            selectedFilter: selectedFilter,
            onFilterChanged: onFilterChanged,
          ),
          SizedBox(height: AppSizes.size12H),

          AyahRangeSelector(
            startAyah: startAyah,
            endAyah: endAyah,
            selectedMode: selectedMode,
            onStartAyahChanged: onStartAyahChanged,
            onEndAyahChanged: onEndAyahChanged,
            onModeChanged: onModeChanged,
            maxAyah: maxAyah,
          ),
          SizedBox(height: AppSizes.size12H),

          SurahListSection(
            surahs: surahs,
            selectedSurah: selectedSurah,
            onSurahSelected: onSurahSelected,
            isSearching: searchController.text.trim().isNotEmpty,
          ),

          SizedBox(height: AppSizes.size20H),

          CustomActionButton(
            title: l10n.startRecitation,
            isPrimary: true,
            icon: Icons.mic_rounded,
            onPressed: onStartRecitation,
          ),

          SizedBox(height: AppSizes.size20H),
        ],
      ),
    );
  }

  Widget _buildSearchField(String hintText) {
    return CustomSearchField(
      controller: searchController,
      onChanged: onSearchChanged,
      hintText: hintText,
    );
  }
}
