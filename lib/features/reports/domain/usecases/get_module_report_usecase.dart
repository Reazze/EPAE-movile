import '../../../../core/errors/failures.dart';
import '../entities/module_report.dart';
import '../repositories/report_repository.dart';

class GetModuleReportUseCase {
  const GetModuleReportUseCase(this._repository);

  final ReportRepository _repository;

  FutureEither<ModuleReport> call(String moduleId, {DateTime? month}) =>
      _repository.getModuleReport(moduleId, month: month);
}