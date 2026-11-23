import '../../../../core/errors/failures.dart';
import '../entities/module_overview.dart';
import '../repositories/report_repository.dart';

class GetTeacherModulesUseCase {
  const GetTeacherModulesUseCase(this._repository);

  final ReportRepository _repository;

  FutureEither<List<ModuleOverview>> call({DateTime? month}) =>
      _repository.getTeacherModules(month: month);
}