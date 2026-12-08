
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../domain/entities/class_session.dart';
import '../../domain/entities/qr_token.dart';
import '../../domain/repositories/session_repository.dart';
import '../datasources/session_remote_datasource.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../domain/entities/session_attendance.dart';
import '../../domain/entities/session_attendee.dart';

class SessionRepositoryImpl implements SessionRepository {
  const SessionRepositoryImpl(this._remote);

  final SessionRemoteDataSource _remote;

  FutureEither<T> _guard<T>(Future<T> Function() action) async {
    try {
      return right(await action());
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<List<ClassSession>> getTodaySessions() =>
      _guard(_remote.getTodaySessions);

  @override
  FutureEither<ClassSession> openSession(String id) =>
      _guard(() => _remote.openSession(id));

  @override
  FutureEither<ClassSession> closeSession(String id) =>
      _guard(() => _remote.closeSession(id));

  @override
  FutureEither<QrToken> fetchQrToken(String sessionId) =>
      _guard(() => _remote.fetchQrToken(sessionId));

  @override
  FutureEither<SessionAttendance> getSessionAttendance(String sessionId) =>
      _guard(() => _remote.getSessionAttendance(sessionId));

  @override
  FutureEither<SessionAttendee> adjustAttendance({
    required String sessionId,
    required String studentId,
    required AttendanceStatus status,
    required String reason,
  }) =>
      _guard(
        () => _remote.adjustAttendance(
          sessionId: sessionId,
          studentId: studentId,
          status: status,
          reason: reason,
        ),
      );
}
