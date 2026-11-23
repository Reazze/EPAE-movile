import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/utils/name_utils.dart';
import '../../../dashboard/domain/entities/attendance_summary.dart';
import '../../../dashboard/presentation/widgets/attendance_summary_card.dart';
import '../../../dashboard/presentation/widgets/inline_error.dart';
import '../../domain/entities/module_overview.dart';
import '../../domain/entities/student_attendance_row.dart';
import '../providers/teacher_reports_providers.dart';

class ModuleReportArgs {
  const ModuleReportArgs({required this.module, this.month});

  final ModuleOverview module;
  final DateTime? month;
}

class ModuleReportScreen extends ConsumerStatefulWidget {
  const ModuleReportScreen({required this.args, super.key});

  final ModuleReportArgs args;

  @override
  ConsumerState<ModuleReportScreen> createState() => _ModuleReportScreenState();
}

class _ModuleReportScreenState extends ConsumerState<ModuleReportScreen> {
  bool _onlyAtRisk = false;

  bool _atRisk(StudentAttendanceRow row) => row.isAtRisk(
        minRate: AppConfig.minAttendanceRate,
        minSessions: AppConfig.minSessionsForAlert,
      );

  @override
  Widget build(BuildContext context) {
    final module = widget.args.module;
    final key = (moduleId: module.id, month: widget.args.month);
    final report = ref.watch(moduleReportProvider(key));

    return Scaffold(
      appBar: AppBar(title: Text(module.name)),
      body: report.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: InlineError(
            error: error,
            onRetry: () => ref.invalidate(moduleReportProvider(key)),
          ),
        ),
        data: (data) {
          final rows = [...data.students]..sort(
              (a, b) => a.counts.attendanceRate.compareTo(b.counts.attendanceRate),
            );
          final atRiskCount = rows.where(_atRisk).length;
          final visible = _onlyAtRisk ? rows.where(_atRisk).toList() : rows;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AttendanceSummaryCard(
                summary: AttendanceSummary(counts: data.module.counts),
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Solo estudiantes en riesgo ($atRiskCount)'),
                subtitle: Text(
                  'Menos de ${AppConfig.minAttendanceRate.round()}% de asistencia',
                ),
                value: _onlyAtRisk,
                onChanged: (value) => setState(() => _onlyAtRisk = value),
              ),
              const SizedBox(height: 8),
              if (visible.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: Text('Sin estudiantes en este filtro.')),
                )
              else
                for (final row in visible)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _StudentTile(row: row, atRisk: _atRisk(row)),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _StudentTile extends StatelessWidget {
  const _StudentTile({required this.row, required this.atRisk});

  final StudentAttendanceRow row;
  final bool atRisk;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final counts = row.counts;
    final color = atRisk ? AppColors.error : scheme.onSurface;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: atRisk ? AppColors.error.withValues(alpha: 0.5) : scheme.outline,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleCaseName(row.fullName),
                  style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  '${row.dni} · P ${counts.onTimeCount} · T ${counts.lateCount} · F ${counts.absentCount}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                counts.total == 0 ? '—' : '${counts.attendanceRate.round()}%',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
              if (atRisk)
                Text(
                  'En riesgo',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}