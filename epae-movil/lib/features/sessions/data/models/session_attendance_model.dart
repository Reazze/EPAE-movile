import '../../../../core/network/json_utils.dart';
import '../../domain/entities/session_attendance.dart';
import 'class_session_model.dart';
import 'session_attendee_model.dart';

abstract final class SessionAttendanceModel {
  static SessionAttendance fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final attendees = (data['attendees'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(SessionAttendeeModel.fromJson)
        .toList();

    return SessionAttendance(
      session: ClassSessionModel.fromJson(data['session'] as Map<String, dynamic>),
      attendees: attendees,
    );
  }
}