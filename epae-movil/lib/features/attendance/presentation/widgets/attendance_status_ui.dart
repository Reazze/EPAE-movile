import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/attendance_status.dart';

extension AttendanceStatusUi on AttendanceStatus {
  Color get color => switch (this) {
        AttendanceStatus.onTime => AppColors.onTime,
        AttendanceStatus.late => AppColors.late,
        AttendanceStatus.absent => AppColors.absent,
      };

  IconData get icon => switch (this) {
        AttendanceStatus.onTime => Icons.check_circle_rounded,
        AttendanceStatus.late => Icons.schedule_rounded,
        AttendanceStatus.absent => Icons.cancel_rounded,
      };

  String get label => switch (this) {
        AttendanceStatus.onTime => 'Puntual',
        AttendanceStatus.late => 'Tardanza',
        AttendanceStatus.absent => 'Falta',
      };

  String get title => switch (this) {
        AttendanceStatus.onTime => 'Asistencia registrada',
        AttendanceStatus.late => 'Tardanza registrada',
        AttendanceStatus.absent => 'Falta registrada',
      };
}