import 'package:equatable/equatable.dart';

import 'attendance_record.dart';
import 'pending_attendance.dart';

sealed class MarkResult extends Equatable {
  const MarkResult();
}

final class MarkedOnline extends MarkResult {
  const MarkedOnline(this.record);

  final AttendanceRecord record;

  @override
  List<Object?> get props => [record];
}

final class QueuedOffline extends MarkResult {
  const QueuedOffline(this.pending);

  final PendingAttendance pending;

  @override
  List<Object?> get props => [pending];
}