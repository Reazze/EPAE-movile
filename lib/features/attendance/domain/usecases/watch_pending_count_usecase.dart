import '../repositories/attendance_repository.dart';

class WatchPendingCountUseCase {
  const WatchPendingCountUseCase(this._repository);

  final AttendanceRepository _repository;

  Stream<int> call() => _repository.watchPendingCount();
}