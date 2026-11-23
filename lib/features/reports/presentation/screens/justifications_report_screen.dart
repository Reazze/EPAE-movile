import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/name_utils.dart';
import '../../../attendance/presentation/widgets/attendance_status_ui.dart';
import '../../../auth/presentation/providers/current_user_provider.dart';
import '../../../dashboard/presentation/widgets/inline_error.dart';
import '../../../justification/domain/entities/justification_review.dart';
import '../../../justification/presentation/widgets/justification_status_chip.dart';
import '../../domain/entities/justifications_report.dart';
import '../../report_providers.dart';
import '../providers/teacher_reports_providers.dart';
import '../widgets/month_selector.dart';

class JustificationsReportScreen extends ConsumerStatefulWidget {
  const JustificationsReportScreen({super.key});

  @override
  ConsumerState<JustificationsReportScreen> createState() =>
      _JustificationsReportScreenState();
}

class _JustificationsReportScreenState
    extends ConsumerState<JustificationsReportScreen> {
  late DateTime _month;
  bool _exporting = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _month = DateTime(now.year, now.month);
  }

  Future<void> _export(JustificationsReport report) async {
    final messenger = ScaffoldMessenger.of(context);
    final teacherName = ref.read(currentUserProvider)?.fullName ?? 'Docente';

    setState(() => _exporting = true);
    try {
      await ref.read(reportShareServiceProvider).shareJustificationsReport(
            report: report,
            teacherName: teacherName,
          );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No se pudo generar el PDF. Inténtalo de nuevo.')),
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = justificationsReportProvider(_month);
    final report = ref.watch(provider);
    final theme = Theme.of(context);
    final data = report.valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Reporte para secretaría')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: MonthSelector(
              value: _month,
              allowAll: false,
              onChanged: (month) {
                if (month != null) setState(() => _month = month);
              },
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Incluye las justificaciones resueltas (aprobadas y rechazadas) en el mes seleccionado.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          report.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, _) => InlineError(
              error: error,
              onRetry: () => ref.invalidate(provider),
            ),
            data: (value) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _Stat(label: 'Total', count: value.items.length),
                    const SizedBox(width: 8),
                    _Stat(label: 'Aprobadas', count: value.approvedCount),
                    const SizedBox(width: 8),
                    _Stat(label: 'Rechazadas', count: value.rejectedCount),
                  ],
                ),
                const SizedBox(height: 16),
                if (value.items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Text('No hay justificaciones resueltas en este mes.'),
                    ),
                  )
                else
                  for (final item in value.items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _ReportTile(item: item),
                    ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: (data == null || data.items.isEmpty || _exporting)
                ? null
                : () => _export(data),
            icon: _exporting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.share_outlined),
            label: Text(_exporting ? 'Generando PDF…' : 'Generar PDF y compartir'),
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(label, style: theme.textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.item});

  final JustificationReview item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  titleCaseName(item.studentName),
                  style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              JustificationStatusChip(status: item.status),
            ],
          ),
          Text(
            '${item.moduleName} · ${DateFormat('d MMM', 'es').format(item.sessionDate)} · ${item.attendanceStatus.label}',
            style: theme.textTheme.bodySmall,
          ),
          if (item.reviewComment != null) ...[
            const SizedBox(height: 6),
            Text(item.reviewComment!, style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}