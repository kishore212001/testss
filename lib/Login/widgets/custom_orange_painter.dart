
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class OrangeCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.orange
      ..style = PaintingStyle.fill;

    final path = Path();

    // Start top-left
    path.moveTo(0, 0);

    // Top
    path.lineTo(size.width * 0.75, 0);

    // Top curve
    path.quadraticBezierTo(
      size.width * 1.15,
      size.height * 0.15,
      size.width * 0.75,
      size.height * 0.30,
    );

    // Middle
    path.quadraticBezierTo(
      size.width * 0.50,
      size.height * 0.40,
      size.width * 0.75,
      size.height * 0.50,
    );

    // Bottom curve
    path.quadraticBezierTo(
      size.width * 1.15,
      size.height * 0.65,
      size.width * 0.75,
      size.height * 0.80,
    );

    path.quadraticBezierTo(
      size.width * 0.50,
      size.height * 0.92,
      size.width * 0.75,
      size.height,
    );

    // Bottom-left
    path.lineTo(0, size.height);

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}