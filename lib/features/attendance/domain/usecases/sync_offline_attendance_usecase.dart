import '../../../../core/errors/failures.dart';
import '../entities/sync_summary.dart';
import '../repositories/attendance_repository.dart';

class SyncOfflineAttendanceUseCase {
  const SyncOfflineAttendanceUseCase(this._repository);

  final AttendanceRepository _repository;

  FutureEither<SyncSummary> call() => _repository.syncPending();
}