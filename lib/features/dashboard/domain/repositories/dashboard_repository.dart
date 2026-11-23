import '../../../../core/errors/failures.dart';
import '../entities/attendance_filter.dart';
import '../entities/attendance_summary.dart';
import '../entities/history_page.dart';

abstract interface class DashboardRepository {
  /// Filtro vacío → acumulado del semestre.
  FutureEither<AttendanceSummary> getSummary(AttendanceFilter filter);

  FutureEither<HistoryPage> getHistory({
    int page = 1,
    AttendanceFilter filter = const AttendanceFilter(),
  });
}