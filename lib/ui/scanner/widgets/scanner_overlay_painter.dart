import 'dart:math';

import 'package:material_ui/material_ui.dart';

class ScannerOverlayPainter extends CustomPainter {
  ScannerOverlayPainter({
    this.color = Colors.white,
    this.overlayColor = const Color(0x99000000),
    this.strokeWidth = 3,
    this.cornerRadius = 20,
    this.cornerLength = 48,
    this.frameFraction = 0.7,
  });

  final Color color;
  final Color overlayColor;
  final double strokeWidth;
  final double cornerRadius;
  final double cornerLength;
  final double frameFraction;

  static Rect frameRect(Size size, double fraction) {
    final side = size.shortestSide * fraction;
    return Rect.fromCenter(
      center: size.center(Offset.zero),
      width: side,
      height: side,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rect = frameRect(size, frameFraction);
    final radius = min(cornerRadius, rect.width / 2);
    final length = cornerLength.clamp(radius, rect.width / 2);
    final r = Radius.circular(radius);

    final overlay = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addRRect(RRect.fromRectAndRadius(rect, r));
    canvas.drawPath(overlay, Paint()..color = overlayColor);

    final corners = Path()
      // Top left
      ..moveTo(rect.left, rect.top + length)
      ..lineTo(rect.left, rect.top + radius)
      ..arcToPoint(Offset(rect.left + radius, rect.top), radius: r)
      ..lineTo(rect.left + length, rect.top)
      // Top right
      ..moveTo(rect.right - length, rect.top)
      ..lineTo(rect.right - radius, rect.top)
      ..arcToPoint(Offset(rect.right, rect.top + radius), radius: r)
      ..lineTo(rect.right, rect.top + length)
      // Bottom right
      ..moveTo(rect.right, rect.bottom - length)
      ..lineTo(rect.right, rect.bottom - radius)
      ..arcToPoint(Offset(rect.right - radius, rect.bottom), radius: r)
      ..lineTo(rect.right - length, rect.bottom)
      // Bottom left
      ..moveTo(rect.left + length, rect.bottom)
      ..lineTo(rect.left + radius, rect.bottom)
      ..arcToPoint(Offset(rect.left, rect.bottom - radius), radius: r)
      ..lineTo(rect.left, rect.bottom - length);

    canvas.drawPath(
      corners,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
