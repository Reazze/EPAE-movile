import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../domain/entities/justifications_report.dart';
import '../../domain/entities/module_overview.dart';
import '../../domain/entities/module_report.dart';
import '../../domain/repositories/report_repository.dart';
import '../datasources/report_remote_datasource.dart';

class ReportRepositoryImpl implements ReportRepository {
  const ReportRepositoryImpl(this._remote);

  final ReportRemoteDataSource _remote;

  FutureEither<T> _guard<T>(Future<T> Function() action) async {
    try {
      return right(await action());
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<List<ModuleOverview>> getTeacherModules({DateTime? month}) =>
      _guard(() => _remote.getTeacherModules(month: month));

  @override
  FutureEither<ModuleReport> getModuleReport(String moduleId, {DateTime? month}) =>
      _guard(() => _remote.getModuleReport(moduleId, month: month));

  @override
  FutureEither<JustificationsReport> getJustificationsReport({
    required DateTime from,
    required DateTime to,
  }) =>
      _guard(() => _remote.getJustificationsReport(from: from, to: to));
}