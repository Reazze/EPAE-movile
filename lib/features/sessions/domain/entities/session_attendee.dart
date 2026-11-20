import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import 'attendance_origin.dart';

class SessionAttendee extends Equatable {
  const SessionAttendee({
    required this.studentId,
    required this.fullName,
    required this.dni,
    this.status,
    this.markedAt,
    this.origin,
  });

  final String studentId;
  final String fullName;
  final String dni;
  final AttendanceStatus? status;
  final DateTime? markedAt;
  final AttendanceOrigin? origin;

  bool get hasMarked => status != null;

  @override
  List<Object?> get props =>
      [studentId, fullName, dni, status, markedAt, origin];
}