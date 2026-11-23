import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import 'data/datasources/report_remote_datasource.dart';
import 'data/repositories/report_repository_impl.dart';
import 'data/services/justifications_pdf_service.dart';
import 'data/services/report_share_service.dart';
import 'domain/repositories/report_repository.dart';
import 'domain/usecases/get_justifications_report_usecase.dart';
import 'domain/usecases/get_module_report_usecase.dart';
import 'domain/usecases/get_teacher_modules_usecase.dart';

final reportRemoteDataSourceProvider = Provider<ReportRemoteDataSource>((ref) {
  return ReportRemoteDataSource(ref.watch(dioProvider));
});

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  return ReportRepositoryImpl(ref.watch(reportRemoteDataSourceProvider));
});

final getTeacherModulesUseCaseProvider = Provider<GetTeacherModulesUseCase>((ref) {
  return GetTeacherModulesUseCase(ref.watch(reportRepositoryProvider));
});

final getModuleReportUseCaseProvider = Provider<GetModuleReportUseCase>((ref) {
  return GetModuleReportUseCase(ref.watch(reportRepositoryProvider));
});

final getJustificationsReportUseCaseProvider =
    Provider<GetJustificationsReportUseCase>((ref) {
  return GetJustificationsReportUseCase(ref.watch(reportRepositoryProvider));
});

final reportShareServiceProvider = Provider<ReportShareService>((ref) {
  return const ReportShareService(JustificationsPdfService());
});