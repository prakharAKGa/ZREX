import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

class InstagramGradientBorder extends StatelessWidget {
  final Widget child;
  final double? strokeWidth;
  final double? padding;
  final bool isSeen;

  const InstagramGradientBorder({
    super.key,
    required this.child,
    this.strokeWidth,
    this.padding,
    this.isSeen = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveStroke = strokeWidth ?? AppDimensions.storyRingStroke;
    final effectivePadding = padding ?? AppDimensions.storyRingPadding;

    if (isSeen) {
      return Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.textMuted,
            width: effectiveStroke * 0.7, // slightly thinner when seen
          ),
        ),
        padding: EdgeInsets.all(effectivePadding),
        child: child,
      );
    }

    return CustomPaint(
      painter: _GradientBorderPainter(strokeWidth: effectiveStroke),
      child: Padding(
        padding: EdgeInsets.all(effectivePadding + effectiveStroke),
        child: child,
      ),
    );
  }
}

class _GradientBorderPainter extends CustomPainter {
  final double strokeWidth;

  _GradientBorderPainter({required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final gradient = LinearGradient(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
      colors: AppColors.instagramGradient,
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final radius = size.width / 2;
    canvas.drawCircle(
      Offset(radius, radius),
      radius - strokeWidth / 2,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}