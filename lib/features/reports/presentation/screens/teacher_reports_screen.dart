import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_routes.dart';
import '../../../dashboard/domain/entities/attendance_counts.dart';
import '../../../dashboard/presentation/widgets/inline_error.dart';
import '../../domain/entities/module_overview.dart';
import '../providers/teacher_reports_providers.dart';
import '../widgets/month_selector.dart';
import 'module_report_screen.dart';

class TeacherReportsScreen extends ConsumerWidget {
  const TeacherReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(reportMonthProvider);
    final modules = ref.watch(teacherModulesProvider);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Reportes')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(teacherModulesProvider);
          try {
            await ref.read(teacherModulesProvider.future);
          } catch (_) {
            // El error se muestra en pantalla.
          }
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: MonthSelector(
                value: month,
                onChanged: ref.read(reportMonthProvider.notifier).set,
              ),
            ),
            const SizedBox(height: 16),
            Material(
              color: scheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => context.push(AppRoutes.justificationsReport),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.picture_as_pdf_outlined, color: scheme.primary),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Reporte para secretaría académica',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text('Justificaciones resueltas en PDF'),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Asistencia por módulo',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            modules.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(40),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => InlineError(
                error: error,
                onRetry: () => ref.invalidate(teacherModulesProvider),
              ),
              data: (items) => items.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: Text('Sin datos para este periodo.')),
                    )
                  : Column(
                      children: [
                        for (final module in items)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _ModuleCard(
                              module: module,
                              onTap: () => context.push(
                                AppRoutes.moduleReport(module.id),
                                extra: ModuleReportArgs(module: module, month: month),
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.module, required this.onTap});

  final ModuleOverview module;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final counts = module.counts;

    return Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      module.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    counts.total == 0 ? '—' : '${counts.attendanceRate.round()}%',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Text(
                '${module.sessionsHeld} sesiones · ${module.studentCount} estudiantes',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              _Bar(counts: counts),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.counts});

  final AttendanceCounts counts;

  @override
  Widget build(BuildContext context) {
    Widget segment(int value, Color color) => value == 0
        ? const SizedBox.shrink()
        : Expanded(flex: value, child: ColoredBox(color: color));

    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 10,
        child: counts.total == 0
            ? ColoredBox(color: Theme.of(context).colorScheme.outline)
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