import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/themes/colors/app_colors.dart';

class SebhaRing extends StatefulWidget {
  const SebhaRing({
    super.key,
    required this.zekr,
    required this.counter,
    required this.onTap,
  });

  final String zekr;
  final int counter;
  final VoidCallback onTap;

  @override
  State<SebhaRing> createState() => _SebhaRingState();
}

class _SebhaRingState extends State<SebhaRing> with TickerProviderStateMixin {
  /// موجة بتطلع مع كل ضغطة
  late final AnimationController _ripple;

  /// تنفّس خفيف للهالة وهي ساكنة
  late final AnimationController _idle;

  double _angle = 0;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();

    _ripple = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _idle = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant SebhaRing oldWidget) {
    super.didUpdateWidget(oldWidget);

    // العداد رجع للصفر = خلّصت دورة ذكر
    if (widget.counter < oldWidget.counter) {
      HapticFeedback.heavyImpact();
    }
  }

  @override
  void dispose() {
    _ripple.dispose();
    _idle.dispose();
    super.dispose();
  }

  void _handleTap() {
    HapticFeedback.selectionClick();
    _ripple.forward(from: 0);

    setState(() => _angle += (2 * math.pi) / 20);

    widget.onTap();
  }

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final double imageW = 300.w;
    final double ringH = 300.h;
    final double headW = 85.w;
    final double headH = 100.h;
    final double ringTop = headH - 20.h;

    return GestureDetector(
      onTap: _handleTap,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: _pressed ? 0.965 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: SizedBox(
          width: imageW,
          height: ringH + headH - 20.h,
          child: Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              // الهالة + الموجة
              Positioned(
                top: ringTop,
                child: IgnorePointer(
                  child: SizedBox(
                    width: imageW,
                    height: ringH,
                    child: AnimatedBuilder(
                      animation: Listenable.merge([_idle, _ripple]),
                      builder: (context, _) {
                        final breath = Curves.easeInOut.transform(_idle.value);
                        final t = Curves.easeOutCubic.transform(_ripple.value);

                        return Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            // glow ناعم بينبض
                            Container(
                              width: imageW * (0.95 + 0.08 * breath),
                              height: imageW * (0.95 + 0.08 * breath),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    AppColors.primary.withValues(
                                      alpha: 0.10 + 0.08 * breath,
                                    ),
                                    AppColors.primary.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                            // موجة الضغطة
                            if (_ripple.isAnimating)
                              Container(
                                width: imageW * (0.7 + 0.6 * t),
                                height: imageW * (0.7 + 0.6 * t),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 2.w,
                                    color: AppColors.primary.withValues(
                                      alpha: 0.45 * (1 - t),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),

              // حلقة الخرز بتلف بنعومة
              Positioned(
                top: ringTop,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: _angle),
                  duration: const Duration(milliseconds: 420),
                  curve: Curves.easeOutBack,
                  builder: (context, angle, child) {
                    return Transform.rotate(angle: angle, child: child);
                  },
                  child: Image.asset(
                    AppAssets.ring,
                    width: imageW,
                    height: ringH,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // راس المسبحة بتنط نطّة صغيرة مع كل ضغطة
              Positioned(
                top: 0,
                child: AnimatedBuilder(
                  animation: _ripple,
                  builder: (context, child) {
                    final dy = -6.h * math.sin(math.pi * _ripple.value);
                    return Transform.translate(
                      offset: Offset(0, dy),
                      child: child,
                    );
                  },
                  child: Image.asset(
                    AppAssets.head,
                    width: headW,
                    height: headH,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // الذكر والعداد
              Positioned(
                top: headH + ringH * 0.30,
                left: 0,
                right: 0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.25),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: Text(
                        widget.zekr,
                        key: ValueKey(widget.zekr),
                        style: _textStyle(),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.7, end: 1).animate(
                            CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOutBack,
                            ),
                          ),
                          child: child,
                        ),
                      ),
                      child: Text(
                        '${widget.counter}',
                        key: ValueKey(widget.counter),
                        style: _textStyle().copyWith(
                          fontSize: 40.sp,
                          shadows: [
                            Shadow(
                              color: AppColors.primary.withValues(alpha: 0.55),
                              blurRadius: 14,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle _textStyle() => TextStyle(
    fontFamily: 'JannaLT',
    fontSize: 28.sp,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}
