import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';
import 'package:islami/features/hadith/presentation/views/widgets/hadith_card.dart';

/// السلايدر الأفقي للكروت: الكارت اللي في النص كبير والجانبيين أصغر شوية.
class HadithCarousel extends StatefulWidget {
  const HadithCarousel({
    super.key,
    required this.hadiths,
    this.initialPage = 0,
    this.onPageChanged,
    this.onHadithTap,
  });

  final List<HadithEntity> hadiths;
  final int initialPage;
  final ValueChanged<int>? onPageChanged;

  /// يتم استدعاؤه عند الضغط على كارت الحديث.
  final ValueChanged<HadithEntity>? onHadithTap;

  @override
  State<HadithCarousel> createState() => _HadithCarouselState();
}

class _HadithCarouselState extends State<HadithCarousel> {
  late final PageController _controller = PageController(
    viewportFraction: 0.74,
    initialPage: widget.initialPage,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _currentPage() {
    if (_controller.hasClients && _controller.position.haveDimensions) {
      return _controller.page ?? widget.initialPage.toDouble();
    }

    return widget.initialPage.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    // RTL ثابت: أول كارت على اليمين والسحب ناحية الشمال للتالي.
    return Directionality(
      textDirection: TextDirection.rtl,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.hadiths.length,
        onPageChanged: widget.onPageChanged,
        itemBuilder: (context, index) {
          final hadith = widget.hadiths[index];

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final distance = (_currentPage() - index).abs().clamp(0.0, 1.0);

              final scale = 1 - (0.06 * distance);

              return Center(
                child: Transform.scale(
                  scale: scale,
                  child: SizedBox(
                    height: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: child,
                    ),
                  ),
                ),
              );
            },
            child: GestureDetector(
              onTap: () => widget.onHadithTap?.call(hadith),
              child: HadithCard(hadith: hadith),
            ),
          );
        },
      ),
    );
  }
}
