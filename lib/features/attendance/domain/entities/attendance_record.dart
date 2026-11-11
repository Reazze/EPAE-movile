import 'package:equatable/equatable.dart';

import 'attendance_status.dart';
import 'sync_status.dart';

class AttendanceRecord extends Equatable {
  const AttendanceRecord({
    required this.id,
    required this.status,
    required this.syncStatus,
    required this.markedAt,
    this.moduleName,
    this.message,
  });

  final String id;
  final AttendanceStatus status;
  final SyncStatus syncStatus;

  /// Hora oficial registrada por el servidor.
  final DateTime markedAt;
  final String? moduleName;
  final String? message;

  @override
  List<Object?> get props =>
      [id, status, syncStatus, markedAt, moduleName, message];
}