import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../entities/session_attendee.dart';
import '../repositories/session_repository.dart';

class AdjustAttendanceUseCase {
  const AdjustAttendanceUseCase(this._repository);

  static const int minReasonLength = 5;
  static const int maxReasonLength = 200;

  final SessionRepository _repository;

  FutureEither<SessionAttendee> call({
    required String sessionId,
    required String studentId,
    required AttendanceStatus status,
    required String reason,
  }) async {
    final cleaned = reason.trim();

    if (cleaned.length < minReasonLength) {
      return left(
        const ValidationFailure(
          'Indica el motivo de la corrección (mínimo $minReasonLength caracteres).',
        ),
      );
    }
    if (cleaned.length > maxReasonLength) {
      return left(
        const ValidationFailure(
          'El motivo no puede superar los $maxReasonLength caracteres.',
        ),
      );
    }

    return _repository.adjustAttendance(
      sessionId: sessionId,
      studentId: studentId,
      status: status,
      reason: cleaned,
    );
  }
}