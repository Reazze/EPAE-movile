import 'package:flutter/material.dart';

class NetworkBackground extends StatelessWidget {
  const NetworkBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(
          painter: _NetworkPainter(Theme.of(context).colorScheme.primary),
        ),
        child,
      ],
    );
  }
}

class _NetworkPainter extends CustomPainter {
  const _NetworkPainter(this.color);

  final Color color;

  static const List<Offset> _nodes = [
    Offset(0.02, 0.04),
    Offset(0.14, 0.09),
    Offset(0.28, 0.03),
    Offset(0.08, 0.20),
    Offset(0.22, 0.17),
    Offset(0.95, 0.05),
    Offset(0.82, 0.12),
    Offset(0.97, 0.22),
    Offset(0.72, 0.03),
    Offset(0.04, 0.86),
    Offset(0.16, 0.93),
    Offset(0.30, 0.97),
    Offset(0.06, 0.99),
    Offset(0.96, 0.84),
    Offset(0.84, 0.92),
    Offset(0.70, 0.98),
    Offset(0.93, 0.97),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final points = _nodes
        .map((n) => Offset(n.dx * size.width, n.dy * size.height))
        .toList();
    final maxDistance = size.shortestSide * 0.45;

    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..strokeWidth = 1;
    final dotPaint = Paint()..color = color.withValues(alpha: 0.35);

    for (var i = 0; i < points.length; i++) {
      for (var j = i + 1; j < points.length; j++) {
        if ((points[i] - points[j]).distance < maxDistance) {
          canvas.drawLine(points[i], points[j], linePaint);
        }
      }
    }
    for (final p in points) {
      canvas.drawCircle(p, 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_NetworkPainter oldDelegate) => oldDelegate.color != color;
}