import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:islami/core/themes/colors/app_colors.dart';
import 'package:islami/core/themes/text_style/app_text_styles.dart';
import 'package:islami/core/utils/app_sizes.dart';

enum AppLoadingMode { fullScreen, content }

class AppLoadingView extends StatefulWidget {
  final String? message;
  final IconData icon;
  final AppLoadingMode mode;
  final Color? backgroundColor;

  const AppLoadingView({
    super.key,
    this.message,
    this.icon = Icons.auto_awesome_rounded,
    this.mode = AppLoadingMode.fullScreen,
    this.backgroundColor,
  });

  @override
  State<AppLoadingView> createState() => _AppLoadingViewState();
}

class _AppLoadingViewState extends State<AppLoadingView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ringSize = AppSizes.size56W * 1.3;

    final loadingContent = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final pulse = (math.sin(_controller.value * 2 * math.pi) + 1) / 2;

              return SizedBox(
                width: ringSize * 1.6,
                height: ringSize * 1.6,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: ringSize * (1.0 + 0.35 * pulse),
                      height: ringSize * (1.0 + 0.35 * pulse),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColors.primary.withValues(
                              alpha: 0.22 * (1 - pulse * 0.5),
                            ),
                            AppColors.primary.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                    Transform.rotate(
                      angle: _controller.value * 2 * math.pi,
                      child: CustomPaint(
                        size: Size(ringSize, ringSize),
                        painter: _RingPainter(
                          color: AppColors.primary,
                          strokeWidth: AppSizes.size2W * 1.5,
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: 0.9 + 0.12 * pulse,
                      child: Opacity(
                        opacity: 0.75 + 0.25 * pulse,
                        child: Icon(
                          widget.icon,
                          color: AppColors.primary,
                          size: AppSizes.icon22,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          if (widget.message != null) ...[
            SizedBox(height: AppSizes.icon16),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: Row(
                key: ValueKey(widget.message),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.message!,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.primary.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  SizedBox(width: AppSizes.size4W),
                  _AnimatedDots(controller: _controller),
                ],
              ),
            ),
          ],
        ],
      ),
    );

    final backgroundColor =
        widget.backgroundColor ??
        (widget.mode == AppLoadingMode.fullScreen
            ? AppColors.primaryBackground
            : Colors.transparent);

    return ColoredBox(color: backgroundColor, child: loadingContent);
  }
}

class _RingPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  _RingPainter({required this.color, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = (size.width - strokeWidth) / 2;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = color.withValues(alpha: 0.12),
    );

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: [color.withValues(alpha: 0.0), color],
        stops: const [0.0, 1.0],
        endAngle: math.pi * 1.5,
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 1.5,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
  }
}

class _AnimatedDots extends StatelessWidget {
  final Animation<double> controller;

  const _AnimatedDots({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = (controller.value * 3) % 3;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final active = (t - index).clamp(0.0, 1.0);

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.size1_5w),
              child: Opacity(
                opacity: 0.25 + 0.75 * active,
                child: Container(
                  width: AppSizes.size1_5w * 2,
                  height: AppSizes.size1_5w * 2,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
