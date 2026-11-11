import '../../../../core/errors/failures.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../entities/history_page.dart';
import '../repositories/dashboard_repository.dart';

class GetAttendanceHistoryUseCase {
  const GetAttendanceHistoryUseCase(this._repository);

  final DashboardRepository _repository;

  FutureEither<HistoryPage> call({
    int page = 1,
    DateTime? month,
    AttendanceStatus? status,
  }) =>
      _repository.getHistory(page: page, month: month, status: status);
}