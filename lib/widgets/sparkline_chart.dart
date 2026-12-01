import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:ecohome/theme/app_colors.dart';

class SparklineChart extends StatelessWidget {
  const SparklineChart({
    super.key,
    required this.points,
    this.height = 30,
    this.thresholdRatio,
  });

  final List<double> points;
  final double height;

  /// Optional normalized threshold (0.0 = bottom, 1.0 = top) drawn as a dashed red line.
  final double? thresholdRatio;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _SparklinePainter(
          points: points,
          thresholdRatio: thresholdRatio,
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  const _SparklinePainter({
    required this.points,
    this.thresholdRatio,
  });

  final List<double> points;
  final double? thresholdRatio;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    if (thresholdRatio != null) {
      final thresholdY = size.height -
          (thresholdRatio!.clamp(0.0, 1.0) * (size.height - 6) + 3);
      final dashPaint = Paint()
        ..color = AppColors.thresholdLine
        ..strokeWidth = 1.2;

      const dashWidth = 4.0;
      const dashSpace = 4.0;
      double startX = 0;
      while (startX < size.width) {
        canvas.drawLine(
          Offset(startX, thresholdY),
          Offset(math.min(startX + dashWidth, size.width), thresholdY),
          dashPaint,
        );
        startX += dashWidth + dashSpace;
      }
    }

    final linePaint = Paint()
      ..color = AppColors.accentGreen
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.accentGreen.withValues(alpha: 0.22),
          AppColors.accentGreen.withValues(alpha: 0.0),
        ],
      ).createShader(Offset.zero & size);

    final path = Path();
    final stepX = size.width / (points.length - 1);

    for (var i = 0; i < points.length; i++) {
      final x = i * stepX;
      final clamped = points[i].clamp(0.0, 1.0);
      final y = size.height - (clamped * (size.height - 6) + 3);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        final prevX = (i - 1) * stepX;
        final prevY = size.height -
            (points[i - 1].clamp(0.0, 1.0) * (size.height - 6) + 3);
        final midX = (prevX + x) / 2;
        path.cubicTo(midX, prevY, midX, y, x, y);
      }
    }

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.points != points ||
      oldDelegate.thresholdRatio != thresholdRatio;
}
