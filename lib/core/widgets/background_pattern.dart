import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';

class BackgroundPattern extends StatelessWidget {
  const BackgroundPattern({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _PatternPainter(),
      child: Container(),
    );
  }
}

class _PatternPainter extends CustomPainter {
  static const double _lineSpacing = 50.0;
  static const double _lineOpacity = 0.03;
  static const double _accentOpacity = 0.08;

  @override
  void paint(Canvas canvas, Size size) {
    _drawDiagonalLines(canvas, size);
    _drawAccentShapes(canvas, size);
  }

  void _drawDiagonalLines(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(_lineOpacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (double i = -size.height; i < size.width + size.height; i += _lineSpacing) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i + size.height, size.height),
        paint,
      );
    }

    for (double i = 0; i < size.width + size.height; i += _lineSpacing) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i - size.height, size.height),
        paint,
      );
    }
  }

  void _drawAccentShapes(Canvas canvas, Size size) {
    final accentPaint = Paint()
      ..color = AppColors.lightBlue.withOpacity(_accentOpacity)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.6, -50, 200, 200),
        const Radius.circular(100),
      ),
      accentPaint,
    );

    canvas.drawCircle(
      Offset(-30, size.height * 0.4),
      100,
      accentPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
