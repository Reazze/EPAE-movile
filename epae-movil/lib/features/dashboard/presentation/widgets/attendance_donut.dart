import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/attendance_counts.dart';

class AttendanceDonut extends StatelessWidget {
  const AttendanceDonut({required this.counts, this.size = 130, super.key});

  final AttendanceCounts counts;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasData = counts.total > 0;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size.square(size),
            painter: _DonutPainter(counts: counts, trackColor: scheme.outline),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                hasData ? '${counts.attendanceRate.round()}%' : '—',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              Text(
                'asistencia',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter({required this.counts, required this.trackColor});

  final AttendanceCounts counts;
  final Color trackColor;

  static const double _stroke = 16;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(_stroke / 2);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..color = trackColor;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint);

    if (counts.total == 0) return;

    final segments = [
      (counts.onTimeCount, AppColors.onTime),
      (counts.lateCount, AppColors.late),
      (counts.absentCount, AppColors.absent),
    ];

    var start = -math.pi / 2;
    for (final (value, color) in segments) {
      if (value == 0) continue;
      final sweep = 2 * math.pi * value / counts.total;
      paint.color = color;
      canvas.drawArc(rect, start, sweep, false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter oldDelegate) =>
      oldDelegate.counts != counts || oldDelegate.trackColor != trackColor;
}