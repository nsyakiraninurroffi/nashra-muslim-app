import 'package:flutter/material.dart';
import '../constants/colors.dart';

class IslamicPatternBackground extends StatelessWidget {
  final Widget? child;

  const IslamicPatternBackground({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: IslamicPatternPainter(),
          ),
        ),
        if (child != null) child!,
      ],
    );
  }
}

class IslamicPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.goldMuted.withOpacity(0.04)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final double step = 60.0;

    for (double x = 0; x < size.width; x += step) {
      for (double y = 0; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), step / 2, paint);
        canvas.drawLine(Offset(x - step/2, y), Offset(x + step/2, y), paint);
        canvas.drawLine(Offset(x, y - step/2), Offset(x, y + step/2), paint);
        canvas.drawLine(Offset(x - step/4, y - step/4), Offset(x + step/4, y + step/4), paint);
        canvas.drawLine(Offset(x - step/4, y + step/4), Offset(x + step/4, y - step/4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
