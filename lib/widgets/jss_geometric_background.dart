import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';

class JSSGeometricBackground extends StatelessWidget {
  final Widget child;
  const JSSGeometricBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Full-Screen Continuous Light & Airy Institutional Geometric Artwork Background
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: JSSLightMasterpieceGeometricPainter(),
            ),
          ),
        ),
        // Foreground Content
        child,
      ],
    );
  }
}

class JSSLightMasterpieceGeometricPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Light warm ivory canvas base wash
    final paintCanvasBase = Paint()
      ..color = JSSColors.background
      ..style = PaintingStyle.fill;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paintCanvasBase);

    // Balanced, elegant, light art-directed geometric polygons
    final paintBurgundyRibbon = Paint()
      ..color = const Color(0xFF5D0B0A).withValues(alpha: 0.10)
      ..style = PaintingStyle.fill;

    final paintPrimaryMaroon = Paint()
      ..color = JSSColors.primaryMaroon.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    final paintMediumMaroon = Paint()
      ..color = JSSColors.mediumMaroon.withValues(alpha: 0.06)
      ..style = PaintingStyle.fill;

    final paintGold = Paint()
      ..color = JSSColors.goldenAccent.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;

    // 1. Top-right sweeping Gold geometric polygon
    final pathGold = Path()
      ..moveTo(size.width * 0.3, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.45)
      ..lineTo(size.width * 0.1, size.height * 0.28)
      ..close();
    canvas.drawPath(pathGold, paintGold);

    // 2. Elegant Burgundy diagonal ribbon across upper-mid
    final pathBurgundy = Path()
      ..moveTo(0, size.height * 0.12)
      ..lineTo(size.width, size.height * 0.32)
      ..lineTo(size.width, size.height * 0.60)
      ..lineTo(0, size.height * 0.38)
      ..close();
    canvas.drawPath(pathBurgundy, paintBurgundyRibbon);

    // 3. Primary Maroon large angular framing shape
    final pathMaroon = Path()
      ..moveTo(0, size.height * 0.45)
      ..lineTo(size.width, size.height * 0.65)
      ..lineTo(size.width * 0.25, size.height * 0.88)
      ..lineTo(0, size.height * 0.72)
      ..close();
    canvas.drawPath(pathMaroon, paintPrimaryMaroon);

    // 4. Lower medium maroon structural sweep
    final pathLower = Path()
      ..moveTo(size.width * 0.15, size.height * 0.80)
      ..lineTo(size.width, size.height * 0.72)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(pathLower, paintMediumMaroon);

    // 5. Subtle, refined Gold Diagonal Accent Lines
    final linePaint = Paint()
      ..color = JSSColors.goldenAccent.withValues(alpha: 0.35)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height * 0.08),
      Offset(size.width, size.height * 0.3),
      linePaint,
    );

    canvas.drawLine(
      Offset(0, size.height * 0.45),
      Offset(size.width, size.height * 0.62),
      linePaint,
    );

    canvas.drawLine(
      Offset(0, size.height * 0.76),
      Offset(size.width, size.height * 0.88),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
