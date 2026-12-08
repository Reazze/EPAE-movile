import '../../../../core/errors/failures.dart';
import '../entities/justification.dart';

abstract interface class JustificationRepository {
  FutureEither<Justification> createJustification({
    required String attendanceId,
    required String reason,
    String? attachmentPath,
  });
}