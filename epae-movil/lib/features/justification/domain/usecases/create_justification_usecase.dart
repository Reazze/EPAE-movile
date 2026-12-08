import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/justification.dart';
import '../repositories/justification_repository.dart';

class CreateJustificationUseCase {
  const CreateJustificationUseCase(this._repository);

  static const int minReasonLength = 10;
  static const int maxReasonLength = 500;

  final JustificationRepository _repository;

  FutureEither<Justification> call({
    required String attendanceId,
    required String reason,
    String? attachmentPath,
  }) async {
    final cleaned = reason.trim();

    if (cleaned.length < minReasonLength) {
      return left(
        const ValidationFailure(
          'El motivo debe tener al menos $minReasonLength caracteres.',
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

    return _repository.createJustification(
      attendanceId: attendanceId,
      reason: cleaned,
      attachmentPath: attachmentPath,
    );
  }
}