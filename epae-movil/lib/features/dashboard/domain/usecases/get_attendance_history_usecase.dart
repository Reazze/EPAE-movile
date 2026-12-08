import '../../../../core/errors/failures.dart';
import '../entities/attendance_filter.dart';
import '../entities/history_page.dart';
import '../repositories/dashboard_repository.dart';

class GetAttendanceHistoryUseCase {
  const GetAttendanceHistoryUseCase(this._repository);

  final DashboardRepository _repository;

  FutureEither<HistoryPage> call({
    int page = 1,
    AttendanceFilter filter = const AttendanceFilter(),
  }) =>
      _repository.getHistory(page: page, filter: filter);
}