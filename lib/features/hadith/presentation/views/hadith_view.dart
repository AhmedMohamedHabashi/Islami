import 'package:flutter/material.dart';
import 'package:islami/features/hadith/presentation/views/hadith_body.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_background.dart';

/// الـ HadithCubit بيتوفّر من الراوتر (sl<HadithCubit>()..loadHadiths()).
class HadithView extends StatelessWidget {
  const HadithView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: HadithBackground(child: HadithBody()));
  }
}
