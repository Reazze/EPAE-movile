import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_config.dart';
import '../../core/network/dio_client.dart';
import '../../core/network/network_info.dart';
import '../../core/utils/device_info_service.dart';
import '../../core/utils/location_service.dart';
import 'data/datasources/attendance_local_datasource.dart';
import 'data/datasources/attendance_remote_datasource.dart';
import 'data/repositories/attendance_repository_impl.dart';
import 'domain/repositories/attendance_repository.dart';
import 'domain/usecases/discard_pending_attendance_usecase.dart';
import 'domain/usecases/get_pending_queue_usecase.dart';
import 'domain/usecases/mark_attendance_usecase.dart';
import 'domain/usecases/sync_offline_attendance_usecase.dart';
import 'domain/usecases/watch_pending_count_usecase.dart';

final offlineQueueBoxProvider = Provider<Box<String>>((ref) {
  return Hive.box<String>(AppConfig.offlineQueueBox);
});

final attendanceRemoteDataSourceProvider =
    Provider<AttendanceRemoteDataSource>((ref) {
  return AttendanceRemoteDataSource(ref.watch(dioProvider));
});

final attendanceLocalDataSourceProvider =
    Provider<AttendanceLocalDataSource>((ref) {
  return AttendanceLocalDataSource(ref.watch(offlineQueueBoxProvider));
});

final attendanceRepositoryProvider = Provider<AttendanceRepository>((ref) {
  return AttendanceRepositoryImpl(
    remote: ref.watch(attendanceRemoteDataSourceProvider),
    local: ref.watch(attendanceLocalDataSourceProvider),
    location: ref.watch(locationServiceProvider),
    device: ref.watch(deviceInfoServiceProvider),
    network: ref.watch(networkInfoProvider),
    uuid: const Uuid(),
  );
});

final markAttendanceUseCaseProvider = Provider<MarkAttendanceUseCase>((ref) {
  return MarkAttendanceUseCase(ref.watch(attendanceRepositoryProvider));
});

final syncOfflineAttendanceUseCaseProvider =
    Provider<SyncOfflineAttendanceUseCase>((ref) {
  return SyncOfflineAttendanceUseCase(ref.watch(attendanceRepositoryProvider));
});

final getPendingQueueUseCaseProvider = Provider<GetPendingQueueUseCase>((ref) {
  return GetPendingQueueUseCase(ref.watch(attendanceRepositoryProvider));
});

final discardPendingAttendanceUseCaseProvider =
    Provider<DiscardPendingAttendanceUseCase>((ref) {
  return DiscardPendingAttendanceUseCase(
    ref.watch(attendanceRepositoryProvider),
  );
});

final watchPendingCountUseCaseProvider =
    Provider<WatchPendingCountUseCase>((ref) {
  return WatchPendingCountUseCase(ref.watch(attendanceRepositoryProvider));
});