import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarouselPageView extends StatefulWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final ValueChanged<int>? onPageChanged;
  final bool enableScaleAnimation;
  final double viewportFraction;
  final double cardHeightFactor;
  final double horizontalItemPadding;

  const CarouselPageView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.onPageChanged,
    this.enableScaleAnimation = false,
    this.viewportFraction = 0.82,
    this.cardHeightFactor = 0.68,
    this.horizontalItemPadding = 8.0,
  });

  @override
  State<CarouselPageView> createState() => _CarouselPageViewState();
}

class _CarouselPageViewState extends State<CarouselPageView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: widget.viewportFraction,
      initialPage: 0,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double cardHeight =
        MediaQuery.of(context).size.height * widget.cardHeightFactor;

    return PageView.builder(
      controller: _pageController,
      itemCount: widget.itemCount,
      onPageChanged: widget.onPageChanged,
      itemBuilder: (context, index) {
        final Widget child = Padding(
          padding: EdgeInsets.symmetric(
            horizontal: widget.horizontalItemPadding.w,
          ),
          child: widget.itemBuilder(context, index),
        );

        if (!widget.enableScaleAnimation) {
          return Center(
            child: SizedBox(height: cardHeight, child: child),
          );
        }

        return AnimatedBuilder(
          animation: _pageController,
          builder: (context, animatedChild) {
            double scale = 1.0;
            if (_pageController.position.haveDimensions &&
                _pageController.page != null) {
              final double diff = (_pageController.page! - index).abs();
              scale = (1 - (diff * 0.15)).clamp(0.85, 1.0);
            }
            return Center(
              child: SizedBox(
                height: Curves.easeOut.transform(scale) * cardHeight,
                child: animatedChild,
              ),
            );
          },
          child: child,
        );
      },
    );
  }
}
