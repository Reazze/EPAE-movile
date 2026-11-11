import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import 'data/datasources/dashboard_remote_datasource.dart';
import 'data/repositories/dashboard_repository_impl.dart';
import 'domain/repositories/dashboard_repository.dart';
import 'domain/usecases/get_attendance_history_usecase.dart';
import 'domain/usecases/get_attendance_summary_usecase.dart';

final dashboardRemoteDataSourceProvider =
    Provider<DashboardRemoteDataSource>((ref) {
  return DashboardRemoteDataSource(ref.watch(dioProvider));
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(ref.watch(dashboardRemoteDataSourceProvider));
});

final getAttendanceSummaryUseCaseProvider =
    Provider<GetAttendanceSummaryUseCase>((ref) {
  return GetAttendanceSummaryUseCase(ref.watch(dashboardRepositoryProvider));
});

final getAttendanceHistoryUseCaseProvider =
    Provider<GetAttendanceHistoryUseCase>((ref) {
  return GetAttendanceHistoryUseCase(ref.watch(dashboardRepositoryProvider));
});