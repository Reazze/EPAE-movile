import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import '../../../attendance/domain/entities/sync_status.dart';
import '../../../justification/domain/entities/justification_status.dart';

class HistoryItem extends Equatable {
  const HistoryItem({
    required this.id,
    required this.moduleName,
    required this.status,
    required this.sessionDate,
    required this.syncStatus,
    this.markedAt,
    this.justification,
  });

  final String id;
  final String moduleName;
  final AttendanceStatus status;
  final DateTime sessionDate;
  final DateTime? markedAt;
  final SyncStatus syncStatus;

  /// `null` = sin justificación enviada.
  final JustificationStatus? justification;

  bool get canJustify =>
      status != AttendanceStatus.onTime && justification == null;

  @override
  List<Object?> get props =>
      [id, moduleName, status, sessionDate, markedAt, syncStatus, justification];
}