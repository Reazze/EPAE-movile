import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/mark_result.dart';
import 'attendance_status_ui.dart';

typedef _Line = ({IconData icon, String text});

String _formatDate(DateTime date) =>
    DateFormat("d 'de' MMM, HH:mm", 'es').format(date.toLocal());

class AttendanceResultCard extends StatelessWidget {
  const AttendanceResultCard({
    required this.result,
    required this.onDone,
    super.key,
  });

  final MarkResult result;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    switch (result) {
      case MarkedOnline(:final record):
        final status = record.status;
        return _StatusCard(
          color: status.color,
          icon: status.icon,
          title: status.title,
          badge: status.label,
          lines: [
            if (record.moduleName != null)
              (icon: Icons.menu_book_outlined, text: record.moduleName!),
            (icon: Icons.access_time, text: _formatDate(record.markedAt)),
            if (record.message != null)
              (icon: Icons.info_outline, text: record.message!),
          ],
          buttonLabel: 'Entendido',
          onPressed: onDone,
        );
      case QueuedOffline(:final pending):
        return _StatusCard(
          color: AppColors.offline,
          icon: Icons.cloud_off_rounded,
          title: 'Guardada sin conexión',
          badge: 'Pendiente',
          lines: [
            (icon: Icons.access_time, text: _formatDate(pending.capturedAt)),
            (
              icon: Icons.sync,
              text: 'Se sincronizará automáticamente al recuperar la señal.',
            ),
          ],
          buttonLabel: 'Entendido',
          onPressed: onDone,
        );
    }
  }
}

class AttendanceFailureCard extends StatelessWidget {
  const AttendanceFailureCard({
    required this.failure,
    required this.onDone,
    this.onOpenSettings,
    super.key,
  });

  final Failure failure;
  final VoidCallback onDone;
  final VoidCallback? onOpenSettings;

  IconData get _icon => switch (failure) {
        MockLocationFailure() ||
        UntrustedDeviceFailure() =>
          Icons.gpp_bad_outlined,
        LocationFailure() => Icons.location_off_outlined,
        NetworkFailure() || TimeoutFailure() => Icons.wifi_off_rounded,
        ValidationFailure() => Icons.qr_code_2_rounded,
        DeviceMismatchFailure() => Icons.phonelink_lock_outlined,
        _ => Icons.error_outline_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final needsSettings = failure is LocationFailure &&
        (failure as LocationFailure).code == 'PERMISSION_DENIED_FOREVER';

    return _StatusCard(
      color: AppColors.error,
      icon: _icon,
      title: 'No se pudo registrar',
      lines: [(icon: Icons.info_outline, text: failure.message)],
      buttonLabel: 'Intentar de nuevo',
      onPressed: onDone,
      secondaryLabel: needsSettings && onOpenSettings != null
          ? 'Abrir ajustes'
          : null,
      onSecondary: onOpenSettings,
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.lines,
    required this.buttonLabel,
    required this.onPressed,
    this.badge,
    this.secondaryLabel,
    this.onSecondary,
  });

  final Color color;
  final IconData icon;
  final String title;
  final String? badge;
  final List<_Line> lines;
  final String buttonLabel;
  final VoidCallback onPressed;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withValues(alpha: 0.5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.12),
            ),
            child: Icon(icon, size: 48, color: color),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (badge != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                badge!,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface,
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(line.icon, size: 18, color: scheme.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      line.text,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: onPressed, child: Text(buttonLabel)),
          if (secondaryLabel != null)
            TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
        ],
      ),
    );
  }
}