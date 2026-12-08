import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/router/session_failure_handler.dart';
import '../../domain/entities/justifications_report.dart';
import '../../domain/entities/module_overview.dart';
import '../../domain/entities/module_report.dart';
import '../../report_providers.dart';

class ReportMonthNotifier extends Notifier<DateTime?> {
  @override
  DateTime? build() => null;

  void set(DateTime? month) => state = month;
}

/// `null` = todo el semestre.
final reportMonthProvider =
    NotifierProvider<ReportMonthNotifier, DateTime?>(ReportMonthNotifier.new);

final teacherModulesProvider =
    FutureProvider.autoDispose<List<ModuleOverview>>((ref) async {
  final month = ref.watch(reportMonthProvider);
  final result = await ref.watch(getTeacherModulesUseCaseProvider)(month: month);

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (modules) => modules,
  );
});

typedef ModuleReportKey = ({String moduleId, DateTime? month});

final moduleReportProvider = FutureProvider.autoDispose
    .family<ModuleReport, ModuleReportKey>((ref, key) async {
  final result = await ref.watch(getModuleReportUseCaseProvider)(
    key.moduleId,
    month: key.month,
  );

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (report) => report,
  );
});

/// `month` debe ser el primer día del mes.
final justificationsReportProvider = FutureProvider.autoDispose
    .family<JustificationsReport, DateTime>((ref, month) async {
  final from = DateTime(month.year, month.month);
  final to = DateTime(month.year, month.month + 1, 0);

  final result = await ref.watch(getJustificationsReportUseCaseProvider)(
    from: from,
    to: to,
  );

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (report) => report,
  );
});