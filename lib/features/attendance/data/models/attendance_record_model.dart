import '../../../../core/network/json_utils.dart';
import '../../domain/entities/attendance_record.dart';
import 'attendance_wire_mappers.dart';

abstract final class AttendanceRecordModel {
  static AttendanceRecord fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    return AttendanceRecord(
      id: data['id'].toString(),
      status: AttendanceStatusMapper.fromApi(data['status'] as String?),
      syncStatus: SyncStatusMapper.fromApi(data['sync_status'] as String?),
      markedAt: DateTime.tryParse(data['marked_at'] as String? ?? '')
              ?.toLocal() ??
          DateTime.now(),
      moduleName: data['module_name'] as String?,
      message: data['message'] as String?,
    );
  }
}