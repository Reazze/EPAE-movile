import '../../../../core/errors/failures.dart';
import '../entities/pending_attendance.dart';
import '../repositories/attendance_repository.dart';

class GetPendingQueueUseCase {
  const GetPendingQueueUseCase(this._repository);

  final AttendanceRepository _repository;

  FutureEither<List<PendingAttendance>> call() =>
      _repository.getPendingQueue();
}