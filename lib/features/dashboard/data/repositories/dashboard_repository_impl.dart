import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/history_page.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this._remote);

  final DashboardRemoteDataSource _remote;

  @override
  FutureEither<AttendanceSummary> getSummary({DateTime? month}) async {
    try {
      return right(await _remote.getSummary(month: month));
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<HistoryPage> getHistory({
    int page = 1,
    DateTime? month,
    AttendanceStatus? status,
  }) async {
    try {
      return right(
        await _remote.getHistory(page: page, month: month, status: status),
      );
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }
}