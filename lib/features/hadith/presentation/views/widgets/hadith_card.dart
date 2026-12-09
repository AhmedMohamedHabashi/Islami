import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_card_corners.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_card_footer.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_card_text.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_card_title.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_card_watermark.dart';

/// كارت الحديث الواحد: بيجمّع الخلفية + الزخارف + العنوان + النص + السيلويت.
class HadithCard extends StatelessWidget {
  const HadithCard({super.key, required this.hadith});

  final HadithEntity hadith;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22.r),
      child: ColoredBox(
        color: AppColors.primary,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const Positioned.fill(child: HadithCardWatermark()),
            const HadithCardFooter(),
            const HadithCardCorners(),
            Padding(
              padding: EdgeInsets.fromLTRB(18.w, 22.h, 18.w, 0),
              child: Column(
                children: [
                  HadithCardTitle(title: hadith.title),
                  SizedBox(height: 14.h),
                  Expanded(
                    child: HadithCardText(
                      content: hadith.content,
                      reference: hadith.reference,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
