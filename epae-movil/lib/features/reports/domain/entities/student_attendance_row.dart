import 'package:equatable/equatable.dart';

import '../../../dashboard/domain/entities/attendance_counts.dart';

class StudentAttendanceRow extends Equatable {
  const StudentAttendanceRow({
    required this.studentId,
    required this.fullName,
    required this.dni,
    required this.counts,
  });

  final String studentId;
  final String fullName;
  final String dni;
  final AttendanceCounts counts;

  bool isAtRisk({required double minRate, required int minSessions}) =>
      counts.total >= minSessions && counts.attendanceRate < minRate;

  @override
  List<Object?> get props => [studentId, fullName, dni, counts];
}