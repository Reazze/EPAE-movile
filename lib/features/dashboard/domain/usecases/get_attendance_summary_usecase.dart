import '../../../../core/errors/failures.dart';
import '../entities/attendance_filter.dart';
import '../entities/attendance_summary.dart';
import '../repositories/dashboard_repository.dart';

class GetAttendanceSummaryUseCase {
  const GetAttendanceSummaryUseCase(this._repository);

  final DashboardRepository _repository;

  FutureEither<AttendanceSummary> call({
    AttendanceFilter filter = const AttendanceFilter(),
  }) =>
      _repository.getSummary(filter);
}