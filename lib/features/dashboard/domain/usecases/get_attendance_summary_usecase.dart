import '../../../../core/errors/failures.dart';
import '../entities/attendance_summary.dart';
import '../repositories/dashboard_repository.dart';

class GetAttendanceSummaryUseCase {
  const GetAttendanceSummaryUseCase(this._repository);

  final DashboardRepository _repository;

  FutureEither<AttendanceSummary> call({DateTime? month}) =>
      _repository.getSummary(month: month);
}