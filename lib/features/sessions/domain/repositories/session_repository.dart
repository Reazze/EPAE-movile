import '../../../../core/errors/failures.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../entities/class_session.dart';
import '../entities/qr_token.dart';
import '../entities/session_attendance.dart';
import '../entities/session_attendee.dart';

abstract interface class SessionRepository {
  FutureEither<List<ClassSession>> getTodaySessions();
  FutureEither<ClassSession> openSession(String id);
  FutureEither<ClassSession> closeSession(String id);
  FutureEither<QrToken> fetchQrToken(String sessionId);

  FutureEither<SessionAttendance> getSessionAttendance(String sessionId);

  FutureEither<SessionAttendee> adjustAttendance({
    required String sessionId,
    required String studentId,
    required AttendanceStatus status,
    required String reason,
  });
}