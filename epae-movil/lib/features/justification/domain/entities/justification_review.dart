import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import 'justification_status.dart';

class JustificationReview extends Equatable {
  const JustificationReview({
    required this.id,
    required this.studentName,
    required this.studentDni,
    required this.moduleName,
    required this.sessionDate,
    required this.attendanceStatus,
    required this.reason,
    required this.submittedAt,
    required this.status,
    required this.hasAttachment,
    this.reviewComment,
    this.reviewedAt,
  });

  final String id;
  final String studentName;
  final String studentDni;
  final String moduleName;
  final DateTime sessionDate;
  final AttendanceStatus attendanceStatus;
  final String reason;
  final DateTime submittedAt;
  final JustificationStatus status;
  final bool hasAttachment;
  final String? reviewComment;
  final DateTime? reviewedAt;

  bool get isPending => status == JustificationStatus.pending;

  @override
  List<Object?> get props => [
        id,
        studentName,
        studentDni,
        moduleName,
        sessionDate,
        attendanceStatus,
        reason,
        submittedAt,
        status,
        hasAttachment,
        reviewComment,
        reviewedAt,
      ];
}