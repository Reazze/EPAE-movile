import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/attendance_status.dart';
import '../../domain/entities/sync_status.dart';

abstract final class AttendanceStatusMapper {
  static AttendanceStatus fromApi(String? value) =>
      switch (value?.toUpperCase()) {
        'ON_TIME' => AttendanceStatus.onTime,
        'LATE' => AttendanceStatus.late,
        'ABSENT' => AttendanceStatus.absent,
        _ => throw const ServerException('Estado de asistencia desconocido.'),
      };

  static String toApi(AttendanceStatus status) => switch (status) {
        AttendanceStatus.onTime => 'ON_TIME',
        AttendanceStatus.late => 'LATE',
        AttendanceStatus.absent => 'ABSENT',
      };
}

abstract final class SyncStatusMapper {
  static SyncStatus fromApi(String? value) =>
      value?.toUpperCase() == 'OFFLINE_SYNCED'
          ? SyncStatus.offlineSynced
          : SyncStatus.synced;
}