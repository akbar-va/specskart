import 'package:flutter/material.dart';
import '../models/spectacle.dart';

/// Renders a crisp vector illustration of a pair of spectacles
/// matching the given [shape], [frameColor], and [lensTint].
class SpectacleIllustration extends StatelessWidget {
  const SpectacleIllustration({
    super.key,
    required this.shape,
    required this.frameColor,
    required this.lensTint,
    this.width = 160,
    this.height = 84,
  });

  final FrameShape shape;
  final Color frameColor;
  final Color lensTint;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _SpectaclePainter(
          shape: shape,
          frameColor: frameColor,
          lensTint: lensTint,
        ),
      ),
    );
  }
}

class _SpectaclePainter extends CustomPainter {
  _SpectaclePainter({
    required this.shape,
    required this.frameColor,
    required this.lensTint,
  });

  final FrameShape shape;
  final Color frameColor;
  final Color lensTint;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft shadow beneath the frames
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.88),
        width: w * 0.78,
        height: h * 0.14,
      ),
      shadowPaint,
    );

    final templePaint = Paint()
      ..color = frameColor.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = (h * 0.055).clamp(2.2, 5.0)
      ..strokeCap = StrokeCap.round;

    final framePaint = Paint()
      ..color = frameColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = (h * 0.075).clamp(2.8, 6.5)
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final lensFill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          lensTint,
          lensTint.withValues(alpha: (lensTint.a * 0.55).clamp(0.05, 0.9)),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.fill;

    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.42)
      ..style = PaintingStyle.stroke
      ..strokeWidth = (h * 0.035).clamp(1.2, 3.0)
      ..strokeCap = StrokeCap.round;

    final leftLensRect = Rect.fromLTWH(w * 0.11, h * 0.22, w * 0.33, h * 0.54);
    final rightLensRect = Rect.fromLTWH(w * 0.56, h * 0.22, w * 0.33, h * 0.54);

    // Subtle temples extending backwards
    canvas.drawLine(
      Offset(leftLensRect.left, leftLensRect.top + leftLensRect.height * 0.18),
      Offset(w * 0.03, h * 0.24),
      templePaint,
    );
    canvas.drawLine(
      Offset(rightLensRect.right, rightLensRect.top + rightLensRect.height * 0.18),
      Offset(w * 0.97, h * 0.24),
      templePaint,
    );

    final leftPath = _buildLensPath(leftLensRect, isLeft: true);
    final rightPath = _buildLensPath(rightLensRect, isLeft: false);

    // Fill lenses
    canvas.drawPath(leftPath, lensFill);
    canvas.drawPath(rightPath, lensFill);

    // Specular reflection streaks on both lenses
    canvas.drawLine(
      Offset(leftLensRect.left + leftLensRect.width * 0.22,
          leftLensRect.top + leftLensRect.height * 0.24),
      Offset(leftLensRect.left + leftLensRect.width * 0.42,
          leftLensRect.top + leftLensRect.height * 0.48),
      highlightPaint,
    );
    canvas.drawLine(
      Offset(rightLensRect.left + rightLensRect.width * 0.22,
          rightLensRect.top + rightLensRect.height * 0.24),
      Offset(rightLensRect.left + rightLensRect.width * 0.42,
          rightLensRect.top + rightLensRect.height * 0.48),
      highlightPaint,
    );

    // Draw frame rims
    canvas.drawPath(leftPath, framePaint);
    canvas.drawPath(rightPath, framePaint);

    // Nose bridge
    final bridgeY = h * 0.38;
    final bridgePath = Path()
      ..moveTo(leftLensRect.right, bridgeY)
      ..quadraticBezierTo(w * 0.5, bridgeY - h * 0.09, rightLensRect.left, bridgeY);
    canvas.drawPath(bridgePath, framePaint);

    // Double brow-bar for aviators
    if (shape == FrameShape.aviator) {
      final browPaint = Paint()
        ..color = frameColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = (h * 0.05).clamp(2.0, 4.0)
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(leftLensRect.right - w * 0.03, leftLensRect.top + h * 0.02),
        Offset(rightLensRect.left + w * 0.03, rightLensRect.top + h * 0.02),
        browPaint,
      );
    }
  }

  Path _buildLensPath(Rect rect, {required bool isLeft}) {
    switch (shape) {
      case FrameShape.round:
        final diameter = rect.width < rect.height ? rect.width : rect.height;
        final circleRect = Rect.fromCenter(
          center: rect.center,
          width: diameter,
          height: diameter,
        );
        return Path()..addOval(circleRect);

      case FrameShape.rectangle:
        return Path()
          ..addRRect(
            RRect.fromRectAndRadius(rect, Radius.circular(rect.height * 0.22)),
          );

      case FrameShape.wayfarer:
        final r = rect;
        return Path()
          ..moveTo(r.left, r.top + r.height * 0.12)
          ..quadraticBezierTo(r.center.dx, r.top, r.right, r.top + r.height * 0.12)
          ..lineTo(r.right - r.width * 0.08, r.bottom - r.height * 0.12)
          ..quadraticBezierTo(
              r.center.dx, r.bottom + r.height * 0.06, r.left + r.width * 0.08, r.bottom - r.height * 0.12)
          ..close();

      case FrameShape.aviator:
        final r = rect;
        final innerDip = isLeft ? r.right - r.width * 0.14 : r.left + r.width * 0.14;
        final outerEdge = isLeft ? r.left : r.right;
        return Path()
          ..moveTo(r.left + r.width * 0.1, r.top + r.height * 0.08)
          ..quadraticBezierTo(r.center.dx, r.top, r.right - r.width * 0.1, r.top + r.height * 0.08)
          ..cubicTo(
            r.right + r.width * 0.06,
            r.center.dy,
            innerDip,
            r.bottom + r.height * 0.08,
            r.center.dx,
            r.bottom,
          )
          ..cubicTo(
            outerEdge,
            r.bottom + r.height * 0.02,
            r.left - r.width * 0.04,
            r.center.dy,
            r.left + r.width * 0.1,
            r.top + r.height * 0.08,
          )
          ..close();

      case FrameShape.catEye:
        final r = rect;
        final outerTopY = r.top - r.height * 0.10;
        final innerTopY = r.top + r.height * 0.16;
        if (isLeft) {
          return Path()
            ..moveTo(r.left - r.width * 0.05, outerTopY)
            ..quadraticBezierTo(r.center.dx, r.top + r.height * 0.06, r.right, innerTopY)
            ..quadraticBezierTo(r.right - r.width * 0.04, r.bottom, r.center.dx, r.bottom)
            ..quadraticBezierTo(r.left + r.width * 0.02, r.bottom - r.height * 0.08,
                r.left - r.width * 0.05, outerTopY)
            ..close();
        } else {
          return Path()
            ..moveTo(r.left, innerTopY)
            ..quadraticBezierTo(r.center.dx, r.top + r.height * 0.06, r.right + r.width * 0.05, outerTopY)
            ..quadraticBezierTo(r.right - r.width * 0.02, r.bottom - r.height * 0.08,
                r.center.dx, r.bottom)
            ..quadraticBezierTo(r.left + r.width * 0.04, r.bottom, r.left, innerTopY)
            ..close();
        }
    }
  }

  @override
  bool shouldRepaint(covariant _SpectaclePainter oldDelegate) {
    return oldDelegate.shape != shape ||
        oldDelegate.frameColor != frameColor ||
        oldDelegate.lensTint != lensTint;
  }
}
