import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/attendance_repository.dart';

class DiscardPendingAttendanceUseCase {
  const DiscardPendingAttendanceUseCase(this._repository);

  final AttendanceRepository _repository;

  FutureEither<Unit> call(String id) => _repository.discardPending(id);
}