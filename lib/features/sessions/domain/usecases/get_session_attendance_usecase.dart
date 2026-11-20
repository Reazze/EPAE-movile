import '../../../../core/errors/failures.dart';
import '../entities/session_attendance.dart';
import '../repositories/session_repository.dart';

class GetSessionAttendanceUseCase {
  const GetSessionAttendanceUseCase(this._repository);

  final SessionRepository _repository;

  FutureEither<SessionAttendance> call(String sessionId) =>
      _repository.getSessionAttendance(sessionId);
}