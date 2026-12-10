import 'package:flutter/material.dart';
import 'package:islami/core/shared/widgets/surah_details/surah_details_view.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';

class HadithDetailsPage extends StatelessWidget {
  final HadithEntity hadith;

  const HadithDetailsPage({super.key, required this.hadith});

  @override
  Widget build(BuildContext context) {
    return SurahDetailsView(
      appBarTitle: hadith.title,
      itemTitle: hadith.reference,
      content: hadith.content,
    );
  }
}
