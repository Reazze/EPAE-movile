import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/router/app_routes.dart';
import '../../../attendance/presentation/providers/pending_count_provider.dart';
import '../../../auth/presentation/providers/current_user_provider.dart';
import '../providers/attendance_summary_provider.dart';
import '../widgets/attendance_summary_card.dart';
import '../widgets/inline_error.dart';
import '../providers/attendance_alert_provider.dart';
import '../widgets/attendance_alert_banner.dart';
import '../../../../core/utils/name_utils.dart';
import '../../../auth/presentation/widgets/logout_dialog.dart';
import '../../domain/entities/attendance_filter.dart';

class StudentHomeScreen extends ConsumerWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final summary = ref.watch(attendanceSummaryProvider(const AttendanceFilter()));
    final pending = ref.watch(pendingCountProvider).valueOrNull ?? 0;
    final online = ref.watch(connectivityProvider).valueOrNull ?? true;
    final alert = ref.watch(attendanceAlertProvider);
    final theme = Theme.of(context);

    final name = firstNameOf(user?.fullName);

    return Scaffold(
      appBar: AppBar(
        title: Text(name.isEmpty ? 'Hola' : 'Hola, $name'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () => confirmAndLogout(context, ref),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(attendanceSummaryProvider(const AttendanceFilter()));
          try {
            await ref.read(attendanceSummaryProvider(const AttendanceFilter()).future);
          } catch (_) {
            // El error se muestra en la tarjeta de resumen.
          }
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            _MarkAttendanceCard(onTap: () => context.push(AppRoutes.scan)),
            if (pending > 0 || !online) ...[
              const SizedBox(height: 12),
              _StatusBanner(
                title: pending > 0
                    ? '$pending marcación(es) pendiente(s)'
                    : 'Sin conexión',
                subtitle: pending > 0
                    ? 'Toca para ver la cola de sincronización'
                    : 'Puedes marcar; se sincronizará después',
                onTap: pending > 0
                    ? () => context.push(AppRoutes.offlineQueue)
                    : null,
              ),
            ],            if (alert != null) ...[
              const SizedBox(height: 12),
              AttendanceAlertBanner(alert: alert),
            ],
            const SizedBox(height: 24),
            Text(
              'Asistencia del semestre',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            summary.when(
              data: (data) => AttendanceSummaryCard(summary: data),
              loading: () => const SizedBox(
                height: 160,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => InlineError(
                error: error,
                onRetry: () => ref.invalidate(attendanceSummaryProvider(const AttendanceFilter())),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MarkAttendanceCard extends StatelessWidget {
  const _MarkAttendanceCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20);

    return Material(
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primaryLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.qr_code_scanner, size: 46, color: Colors.white),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Marcar asistencia',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Escanea el QR del aula',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(14);

    return Material(
      color: AppColors.offline.withValues(alpha: 0.12),
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const Icon(Icons.cloud_off_rounded, color: AppColors.offline),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(subtitle, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              if (onTap != null) const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
