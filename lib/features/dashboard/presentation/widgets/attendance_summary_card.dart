import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/attendance_counts.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/module_summary.dart';
import 'attendance_donut.dart';

class AttendanceSummaryCard extends StatelessWidget {
  const AttendanceSummaryCard({required this.summary, super.key});

  final AttendanceSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final counts = summary.counts;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AttendanceDonut(counts: counts),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [
                    _LegendRow(
                      color: AppColors.onTime,
                      label: 'Puntual',
                      value: counts.onTimeCount,
                    ),
                    _LegendRow(
                      color: AppColors.late,
                      label: 'Tardanza',
                      value: counts.lateCount,
                    ),
                    _LegendRow(
                      color: AppColors.absent,
                      label: 'Falta',
                      value: counts.absentCount,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (summary.modules.isNotEmpty) ...[
            const Divider(height: 32),
            Text(
              'Por módulo',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            for (final module in summary.modules) _ModuleBar(module: module),
          ],
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.label,
    required this.value,
  });

  final Color color;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(label)),
          Text('$value', style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _ModuleBar extends StatelessWidget {
  const _ModuleBar({required this.module});

  final ModuleSummary module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final counts = module.counts;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  module.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              Text(
                counts.total == 0 ? '—' : '${counts.attendanceRate.round()}%',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _StackedBar(counts: counts),
        ],
      ),
    );
  }
}

class _StackedBar extends StatelessWidget {
  const _StackedBar({required this.counts});

  final AttendanceCounts counts;

  @override
  Widget build(BuildContext context) {
    final track = Theme.of(context).colorScheme.outline;

    Widget segment(int value, Color color) => value == 0
        ? const SizedBox.shrink()
        : Expanded(flex: value, child: ColoredBox(color: color));

    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 10,
        child: counts.total == 0
            ? ColoredBox(color: track)
            : Row(
                children: [
                  segment(counts.onTimeCount, AppColors.onTime),
                  segment(counts.lateCount, AppColors.late),
                  segment(counts.absentCount, AppColors.absent),
                ],
              ),
      ),
    );
  }
}