import 'package:flutter/material.dart';

enum FeatureDoodle {
  feed,
  search,
  profile,
  pets,
  associations;

  Path draw() => switch (this) {
    feed =>
      Path()
        ..moveTo(8, 13)
        ..quadraticBezierTo(10, 10, 14, 11)
        ..lineTo(28, 12)
        ..quadraticBezierTo(32, 12, 31, 16)
        ..lineTo(30, 30)
        ..quadraticBezierTo(30, 33, 26, 33)
        ..lineTo(9, 32)
        ..quadraticBezierTo(6, 32, 6, 28)
        ..close()
        ..moveTo(12, 19)
        ..quadraticBezierTo(18, 18, 25, 20)
        ..moveTo(12, 25)
        ..lineTo(22, 24)
        ..moveTo(15, 7)
        ..quadraticBezierTo(24, 6, 33, 8)
        ..quadraticBezierTo(36, 8, 36, 13)
        ..lineTo(35, 29),
    search =>
      Path()
        ..moveTo(17, 7)
        ..cubicTo(28, 6, 31, 20, 23, 26)
        ..cubicTo(14, 32, 5, 25, 7, 16)
        ..quadraticBezierTo(8, 8, 17, 7)
        ..moveTo(25, 25)
        ..quadraticBezierTo(30, 30, 35, 35)
        ..moveTo(11, 17)
        ..quadraticBezierTo(12, 13, 16, 12),
    profile =>
      Path()
        ..moveTo(20, 6)
        ..cubicTo(29, 5, 30, 20, 21, 20)
        ..cubicTo(11, 21, 11, 7, 20, 6)
        ..moveTo(7, 34)
        ..cubicTo(7, 27, 14, 24, 21, 24)
        ..quadraticBezierTo(32, 24, 34, 34)
        ..quadraticBezierTo(20, 36, 7, 34),
    pets =>
      Path()
        ..moveTo(11, 29)
        ..cubicTo(10, 25, 16, 23, 18, 19)
        ..quadraticBezierTo(21, 16, 25, 21)
        ..cubicTo(28, 24, 34, 27, 30, 32)
        ..cubicTo(27, 35, 23, 31, 20, 32)
        ..quadraticBezierTo(12, 35, 11, 29)
        ..close()
        ..addOval(const Rect.fromLTWH(6, 14, 6, 8))
        ..addOval(const Rect.fromLTWH(13, 6, 6, 9))
        ..addOval(const Rect.fromLTWH(23, 5, 6, 9))
        ..addOval(const Rect.fromLTWH(30, 13, 6, 8)),
    associations =>
      Path()
        ..moveTo(21, 23)
        ..cubicTo(16, 19, 9, 15, 11, 10)
        ..cubicTo(12, 5, 18, 5, 21, 10)
        ..cubicTo(24, 5, 31, 6, 31, 11)
        ..quadraticBezierTo(32, 16, 21, 23)
        ..close()
        ..moveTo(6, 27)
        ..quadraticBezierTo(10, 22, 16, 27)
        ..lineTo(20, 30)
        ..lineTo(25, 29)
        ..moveTo(7, 30)
        ..quadraticBezierTo(17, 37, 22, 36)
        ..quadraticBezierTo(27, 35, 35, 28)
        ..quadraticBezierTo(36, 24, 32, 26)
        ..lineTo(25, 29),
  };
}

class FeatureDoodlePainter extends CustomPainter {
  const FeatureDoodlePainter(this.doodle, {this.color = Colors.white});

  final FeatureDoodle doodle;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 42, size.height / 42);
    final path = doodle.draw();
    final ink = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, ink);
    canvas.translate(0.55, -0.4);
    ink
      ..color = color.withValues(alpha: 0.4)
      ..strokeWidth = 0.8;
    canvas.drawPath(path, ink);
    canvas.restore();
  }

  @override
  bool shouldRepaint(FeatureDoodlePainter oldDelegate) {
    return oldDelegate.doodle != doodle || oldDelegate.color != color;
  }
}
