import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/name_utils.dart';
import '../../../attendance/presentation/widgets/attendance_status_ui.dart';
import '../../../dashboard/presentation/widgets/inline_error.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/justification_status.dart';
import '../providers/justification_review_providers.dart';
import '../widgets/justification_status_chip.dart';

class JustificationInboxScreen extends ConsumerStatefulWidget {
  const JustificationInboxScreen({super.key});

  @override
  ConsumerState<JustificationInboxScreen> createState() =>
      _JustificationInboxScreenState();
}

class _JustificationInboxScreenState
    extends ConsumerState<JustificationInboxScreen> {
  JustificationStatus _status = JustificationStatus.pending;

  @override
  Widget build(BuildContext context) {
    final provider = justificationInboxProvider(_status);
    final inbox = ref.watch(provider);

    return Scaffold(
      appBar: AppBar(title: const Text('Justificaciones')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<JustificationStatus>(
                segments: const [
                  ButtonSegment(
                    value: JustificationStatus.pending,
                    label: Text('Pendientes'),
                  ),
                  ButtonSegment(
                    value: JustificationStatus.approved,
                    label: Text('Aprobadas'),
                  ),
                  ButtonSegment(
                    value: JustificationStatus.rejected,
                    label: Text('Rechazadas'),
                  ),
                ],
                selected: {_status},
                onSelectionChanged: (selection) =>
                    setState(() => _status = selection.first),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(provider);
                try {
                  await ref.read(provider.future);
                } catch (_) {
                  // El error se muestra en pantalla.
                }
              },
              child: inbox.when(
                loading: () => ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 120),
                    Center(child: CircularProgressIndicator()),
                  ],
                ),
                error: (error, _) => ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    InlineError(
                      error: error,
                      onRetry: () => ref.invalidate(provider),
                    ),
                  ],
                ),
                data: (items) {
                  if (items.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 100),
                        Center(child: Text('No hay justificaciones en esta bandeja.')),
                      ],
                    );
                  }

                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) => _InboxTile(item: items[index]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InboxTile extends StatelessWidget {
  const _InboxTile({required this.item});

  final JustificationReview item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final status = item.attendanceStatus;

    return Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => context.push(
          AppRoutes.justificationReview(item.id),
          extra: item,
        ),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.outline),
          ),
          child: Row(
            children: [
              Icon(status.icon, color: status.color),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titleCaseName(item.studentName),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${item.moduleName} · ${DateFormat('d MMM', 'es').format(item.sessionDate)} · ${status.label}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              JustificationStatusChip(status: item.status),
            ],
          ),
        ),
      ),
    );
  }
}