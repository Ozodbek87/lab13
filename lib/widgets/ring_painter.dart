import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Grey full circle + teal arc from the top. [progress] goes from 0 to 1.
class RingPainter extends CustomPainter {
  RingPainter(this.progress, {this.color = Colors.teal});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 12.0;
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = (math.min(size.width, size.height) - stroke) / 2;

    final base = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawCircle(center, radius, base);

    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(RingPainter old) =>
      old.progress != progress || old.color != color;
}

/// Three dots that grow and shrink one after another.
class DotsPainter extends CustomPainter {
  DotsPainter(this.progress, this.color) : super(repaint: progress);

  final Animation<double> progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (var i = 0; i < 3; i++) {
      final s = math.sin((progress.value + i / 3) * 2 * math.pi);
      final r = 8 + 6 * s; // 2 .. 14
      final cx = size.width * (i + 0.5) / 3;
      canvas.drawCircle(Offset(cx, size.height / 2), r, paint);
    }
  }

  @override
  bool shouldRepaint(DotsPainter old) => old.color != color;
}
