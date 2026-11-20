import '../../../../core/network/json_utils.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../domain/entities/attendance_origin.dart';
import '../../domain/entities/session_attendee.dart';

abstract final class SessionAttendeeModel {
  static SessionAttendee fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    final rawStatus = data['status'] as String?;

    return SessionAttendee(
      studentId: data['student_id'].toString(),
      fullName: data['full_name'] as String? ?? '—',
      dni: data['dni'].toString(),
      status:
          rawStatus == null ? null : AttendanceStatusMapper.fromApi(rawStatus),
      markedAt: DateTime.tryParse(data['marked_at'] as String? ?? '')?.toLocal(),
      origin: switch ((data['source'] as String?)?.toUpperCase()) {
        'QR' => AttendanceOrigin.qr,
        'MANUAL' => AttendanceOrigin.manual,
        'TEACHER' => AttendanceOrigin.teacher,
        _ => null,
      },
    );
  }
}