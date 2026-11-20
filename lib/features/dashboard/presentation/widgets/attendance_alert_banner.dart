import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_config.dart';
import '../../domain/entities/attendance_alert.dart';

class AttendanceAlertBanner extends StatelessWidget {
  const AttendanceAlertBanner({required this.alert, super.key});

  final AttendanceAlert alert;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final critical = alert.level == AlertLevel.critical;
    final color = critical ? AppColors.error : AppColors.late;

    final lines = [
      'Tu asistencia general es ${alert.overallRate.round()}%. '
          'El mínimo requerido es ${AppConfig.minAttendanceRate.round()}%.',
      if (alert.modules.isNotEmpty) 'Módulos: ${alert.modules.join(', ')}.',
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            critical ? Icons.error_outline : Icons.warning_amber_rounded,
            color: color,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  critical ? 'Riesgo por inasistencias' : 'Cuida tu asistencia',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                for (final line in lines)
                  Text(line, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}