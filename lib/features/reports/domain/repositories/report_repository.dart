import '../../../../core/errors/failures.dart';
import '../entities/justifications_report.dart';
import '../entities/module_overview.dart';
import '../entities/module_report.dart';

abstract interface class ReportRepository {
  /// `month == null` → acumulado del semestre.
  FutureEither<List<ModuleOverview>> getTeacherModules({DateTime? month});

  FutureEither<ModuleReport> getModuleReport(String moduleId, {DateTime? month});

  FutureEither<JustificationsReport> getJustificationsReport({
    required DateTime from,
    required DateTime to,
  });
}