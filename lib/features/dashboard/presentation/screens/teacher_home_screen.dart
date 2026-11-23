import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/name_utils.dart';
import '../../../auth/presentation/providers/current_user_provider.dart';
import '../../../sessions/domain/entities/class_session.dart';
import '../../../sessions/domain/entities/session_status.dart';
import '../../../sessions/presentation/providers/session_actions_controller.dart';
import '../../../sessions/presentation/providers/today_sessions_provider.dart';
import '../../../justification/presentation/providers/justification_review_providers.dart';
import '../widgets/inline_error.dart';

class TeacherHomeScreen extends ConsumerWidget {
  const TeacherHomeScreen({super.key});

  Future<void> _open(BuildContext context, WidgetRef ref, String id) async {
    final failure = await ref.read(sessionActionsControllerProvider.notifier).open(id);
    if (failure != null && context.mounted) _showMessage(context, failure.message);
  }

  Future<void> _close(BuildContext context, WidgetRef ref, String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cerrar sesión de clase'),
        content: const Text(
          'Al cerrar, los estudiantes ya no podrán marcar asistencia. ¿Continuar?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final failure = await ref.read(sessionActionsControllerProvider.notifier).close(id);
    if (failure != null && context.mounted) _showMessage(context, failure.message);
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final sessions = ref.watch(todaySessionsProvider);
    final busy = ref.watch(sessionActionsControllerProvider).isLoading;
    final name = firstNameOf(user?.fullName);
    final pendingReviews = ref.watch(pendingJustificationsCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(name.isEmpty ? 'Panel docente' : 'Hola, $name'),
        actions: [
          IconButton(
            tooltip: 'Reportes',
            onPressed: () => context.push(AppRoutes.teacherReports),
            icon: const Icon(Icons.assessment_outlined),
          ),
          IconButton(
            tooltip: 'Justificaciones',
            onPressed: () => context.push(AppRoutes.justificationInbox),
            icon: Badge(
              isLabelVisible: pendingReviews > 0,
              label: Text('$pendingReviews'),
              child: const Icon(Icons.fact_check_outlined),
            ),
          ),
          IconButton(
            tooltip: 'Mi perfil',
            onPressed: () => context.push(AppRoutes.teacherProfile),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(todaySessionsProvider);
          try {
            await ref.read(todaySessionsProvider.future);
          } catch (_) {
            // El error se muestra en pantalla.
          }
        },
        child: sessions.when(
          loading: () => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: const [
              SizedBox(height: 200),
              Center(child: CircularProgressIndicator()),
            ],
          ),
          error: (error, _) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              InlineError(
                error: error,
                onRetry: () => ref.invalidate(todaySessionsProvider),
              ),
            ],
          ),
          data: (items) {
            if (items.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 160),
                  Center(child: Text('No tienes sesiones programadas para hoy.')),
                ],
              );
            }

            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final session = items[index];
                return _SessionCard(
                  session: session,
                  busy: busy,
                  onOpen: () => _open(context, ref, session.id),
                  onClose: () => _close(context, ref, session.id),
                  onShowQr: () => context.push(
                    AppRoutes.sessionQr(session.id),
                    extra: session,
                  ),
                                    onDetail: () => context.push(
                    AppRoutes.sessionDetail(session.id),
                    extra: session,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({
    required this.session,
    required this.busy,
    required this.onOpen,
    required this.onClose,
    required this.onShowQr,
    required this.onDetail,
  });

  final ClassSession session;
  final bool busy;
  final VoidCallback onOpen;
  final VoidCallback onClose;
  final VoidCallback onShowQr;
  final VoidCallback onDetail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final time = DateFormat.Hm('es');

    final (label, color) = switch (session.status) {
      SessionStatus.scheduled => ('Programada', AppColors.offline),
      SessionStatus.open => ('Abierta', AppColors.onTime),
      SessionStatus.closed => ('Cerrada', AppColors.absent),
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  session.moduleName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            [
              '${time.format(session.startsAt)} – ${time.format(session.endsAt)}',
              if (session.classroom != null) session.classroom!,
            ].join(' · '),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          if (session.status == SessionStatus.scheduled) ...[
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: busy ? null : onOpen,
              child: const Text('Abrir sesión'),
            ),
          ],
          if (session.status == SessionStatus.open) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: busy ? null : onShowQr,
                    icon: const Icon(Icons.qr_code_2),
                    label: const Text('Mostrar QR'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: busy ? null : onClose,
                    child: const Text('Cerrar'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: onDetail,
              icon: const Icon(Icons.groups_outlined),
              label: const Text('Ver asistencia en vivo'),
            ),
          ],
          if (session.status == SessionStatus.closed) ...[
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: onDetail,
              icon: const Icon(Icons.groups_outlined),
              label: const Text('Ver asistencia'),
            ),
          ],
        ],
      ),
    );
  }
}