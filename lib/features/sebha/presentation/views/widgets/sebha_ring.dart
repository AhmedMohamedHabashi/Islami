import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/sebha/presentation/constants/sebha_assets.dart';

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

class _SebhaRingState extends State<SebhaRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _angle = 0;
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
  }

  void _handleTap() {
    setState(() {
      _angle += (2 * math.pi) / 20;
    });

    widget.onTap();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double imageW = 300.w;
    final double ringH = 300.h;
    final double headW = 85.w;
    final double headH = 100.h;

    return GestureDetector(
      onTap: _handleTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: imageW,
        height: ringH + headH - 20.h,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // Rotating beads ring
            Positioned(
              top: headH - 20.h,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(angle: _angle, child: child);
                },
                child: Image.asset(
                  SebhaAssets.ring,
                  width: imageW,
                  height: ringH,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Fixed sebha head
            Positioned(
              top: 0,
              child: Image.asset(
                SebhaAssets.head,
                width: headW,
                height: headH,
                fit: BoxFit.contain,
              ),
            ),

            // Zekr and counter
            Positioned(
              top: headH + ringH * 0.30,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.zekr,
                    style: _textStyle(),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),
                  Text('${widget.counter}', style: _textStyle()),
                ],
              ),
            ),
          ],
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
