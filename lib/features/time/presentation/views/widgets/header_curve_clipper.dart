import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:islami/core/utils/app_sizes.dart';

class HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    double w = size.width;
    double h = size.height;

    double domeWidth = AppSizes.size190W;
    double domeHeight = AppSizes.size65H;
    double startX = (w - domeWidth) / 2;
    double endX = startX + domeWidth;

    path.moveTo(0, h);
    path.lineTo(w, h);
    path.lineTo(w, domeHeight + AppSizes.size15H);
    path.quadraticBezierTo(w, domeHeight, w - AppSizes.radius25, domeHeight);
    path.lineTo(endX + AppSizes.size30W, domeHeight);
    path.quadraticBezierTo(
      endX + AppSizes.size5W,
      domeHeight,
      endX - AppSizes.size5W,
      domeHeight - AppSizes.size15H,
    );
    path.quadraticBezierTo(
      endX - AppSizes.radius25,
      0,
      endX - AppSizes.size45W,
      0,
    );
    path.lineTo(startX + AppSizes.size45W, 0);
    path.quadraticBezierTo(
      startX + AppSizes.radius25,
      0,
      startX + AppSizes.size5W,
      domeHeight - AppSizes.size15H,
    );
    path.quadraticBezierTo(
      startX - AppSizes.size5W,
      domeHeight,
      startX - AppSizes.size30W,
      domeHeight,
    );
    path.lineTo(AppSizes.radius25, domeHeight);
    path.quadraticBezierTo(0, domeHeight, 0, domeHeight + AppSizes.size15H);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
