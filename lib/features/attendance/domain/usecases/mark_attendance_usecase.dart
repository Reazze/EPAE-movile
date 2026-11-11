import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/mark_result.dart';
import '../entities/mark_source.dart';
import '../entities/qr_payload.dart';
import '../repositories/attendance_repository.dart';

class MarkAttendanceUseCase {
  const MarkAttendanceUseCase(this._repository);

  final AttendanceRepository _repository;

  FutureEither<MarkResult> call({
    required String rawPayload,
    required MarkSource source,
  }) async {
    final payload = QrPayload.tryParse(rawPayload);
    if (payload == null) {
      return left(
        ValidationFailure(
          source == MarkSource.qr
              ? 'El código QR no es válido.'
              : 'El código ingresado no es válido.',
        ),
      );
    }
    return _repository.markAttendance(payload: payload, source: source);
  }
}