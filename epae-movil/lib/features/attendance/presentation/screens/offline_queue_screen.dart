import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/errors/failures.dart';
import '../../attendance_providers.dart';
import '../../domain/entities/mark_source.dart';
import '../../domain/entities/pending_attendance.dart';
import '../../domain/entities/sync_status.dart';
import '../providers/pending_queue_provider.dart';
import '../providers/sync_coordinator.dart';

class OfflineQueueScreen extends ConsumerWidget {
  const OfflineQueueScreen({super.key});

  Future<void> _discard(
    BuildContext context,
    WidgetRef ref,
    PendingAttendance item,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Descartar marcación'),
        content: const Text(
          'No se enviará al servidor y se perderá este registro. ¿Continuar?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Descartar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await ref.read(discardPendingAttendanceUseCaseProvider)(item.id);
    ref.invalidate(pendingQueueProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final queue = ref.watch(pendingQueueProvider);
    final sync = ref.watch(syncCoordinatorProvider);

    ref.listen<SyncState>(syncCoordinatorProvider, (previous, next) {
      if (previous?.isSyncing != true || next.isSyncing) return;

      final synced = next.lastSummary?.synced ?? 0;
      final message = next.lastFailure?.message ??
          (synced > 0 ? '$synced marcación(es) sincronizada(s).' : null);

      if (message != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Marcaciones pendientes')),
      body: queue.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              error is Failure ? error.message : 'No se pudo cargar la cola.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
        data: (items) {
          if (items.isEmpty) return const _EmptyState();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: ElevatedButton.icon(
                  onPressed: sync.isSyncing
                      ? null
                      : () => ref.read(syncCoordinatorProvider.notifier).sync(),
                  icon: sync.isSyncing
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.sync),
                  label: Text(
                    sync.isSyncing ? 'Sincronizando…' : 'Sincronizar ahora',
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) => _QueueTile(
                    item: items[index],
                    onDiscard: () => _discard(context, ref, items[index]),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _QueueTile extends StatelessWidget {
  const _QueueTile({required this.item, required this.onDiscard});

  final PendingAttendance item;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final failed = item.syncStatus == SyncStatus.failed;
    final color = failed ? AppColors.error : AppColors.offline;

    final source =
        item.source == MarkSource.qr ? 'Escaneo QR' : 'Código manual';
    final subtitle = [
      '$source · ${failed ? 'Rechazada' : 'Pendiente'}',
      if (item.lastError != null) item.lastError!,
    ].join('\n');

    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outline),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(
            failed ? Icons.error_outline : Icons.schedule,
            color: color,
          ),
        ),
        title: Text(
          DateFormat("d 'de' MMM, HH:mm", 'es')
              .format(item.capturedAt.toLocal()),
        ),
        subtitle: Text(subtitle),
        isThreeLine: item.lastError != null,
        trailing: IconButton(
          tooltip: 'Descartar',
          onPressed: onDiscard,
          icon: const Icon(Icons.delete_outline),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.cloud_done_outlined, size: 72, color: scheme.primary),
          const SizedBox(height: 12),
          const Text('No hay marcaciones pendientes'),
        ],
      ),
    );
  }
}