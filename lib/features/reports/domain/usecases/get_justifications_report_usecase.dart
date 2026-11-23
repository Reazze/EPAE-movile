import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/justifications_report.dart';
import '../repositories/report_repository.dart';

class GetJustificationsReportUseCase {
  const GetJustificationsReportUseCase(this._repository);

  static const int maxRangeDays = 366;

  final ReportRepository _repository;

  FutureEither<JustificationsReport> call({
    required DateTime from,
    required DateTime to,
  }) async {
    if (to.isBefore(from)) {
      return left(
        const ValidationFailure('La fecha final no puede ser anterior a la inicial.'),
      );
    }
    if (to.difference(from).inDays > maxRangeDays) {
      return left(const ValidationFailure('El periodo no puede superar un año.'));
    }
    return _repository.getJustificationsReport(from: from, to: to);
  }
}