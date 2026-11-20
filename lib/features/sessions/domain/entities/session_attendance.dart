import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import 'class_session.dart';
import 'session_attendee.dart';

class SessionAttendance extends Equatable {
  const SessionAttendance({required this.session, required this.attendees});

  final ClassSession session;
  final List<SessionAttendee> attendees;

  int _count(AttendanceStatus status) =>
      attendees.where((a) => a.status == status).length;

  int get total => attendees.length;
  int get onTimeCount => _count(AttendanceStatus.onTime);
  int get lateCount => _count(AttendanceStatus.late);
  int get absentCount => _count(AttendanceStatus.absent);
  int get notMarkedCount => attendees.where((a) => !a.hasMarked).length;
  int get markedCount => total - notMarkedCount;

  @override
  List<Object?> get props => [session, attendees];
}