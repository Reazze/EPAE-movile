import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/justification_status.dart';

class JustificationStatusChip extends StatelessWidget {
  const JustificationStatusChip({required this.status, super.key});

  final JustificationStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      JustificationStatus.pending => ('En revisión', AppColors.offline),
      JustificationStatus.approved => ('Aprobada', AppColors.onTime),
      JustificationStatus.rejected => ('Rechazada', AppColors.error),
    };

    return Container(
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
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}