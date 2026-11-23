import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../domain/entities/attendance_filter.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/history_page.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this._remote);

  final DashboardRemoteDataSource _remote;

  @override
  FutureEither<AttendanceSummary> getSummary(AttendanceFilter filter) async {
    try {
      return right(await _remote.getSummary(filter));
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<HistoryPage> getHistory({
    int page = 1,
    AttendanceFilter filter = const AttendanceFilter(),
  }) async {
    try {
      return right(await _remote.getHistory(page: page, filter: filter));
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }
}