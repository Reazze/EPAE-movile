import '../../../../core/errors/failures.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../entities/attendance_summary.dart';
import '../entities/history_page.dart';

abstract interface class DashboardRepository {
  /// `month == null` → acumulado del semestre.
  FutureEither<AttendanceSummary> getSummary({DateTime? month});

  FutureEither<HistoryPage> getHistory({
    int page = 1,
    DateTime? month,
    AttendanceStatus? status,
  });
}