import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import 'data/datasources/session_remote_datasource.dart';
import 'data/repositories/session_repository_impl.dart';
import 'domain/repositories/session_repository.dart';
import 'domain/usecases/close_session_usecase.dart';
import 'domain/usecases/fetch_qr_token_usecase.dart';
import 'domain/usecases/get_today_sessions_usecase.dart';
import 'domain/usecases/open_session_usecase.dart';
import 'domain/usecases/adjust_attendance_usecase.dart';
import 'domain/usecases/get_session_attendance_usecase.dart';

final sessionRemoteDataSourceProvider = Provider<SessionRemoteDataSource>((ref) {
  return SessionRemoteDataSource(ref.watch(dioProvider));
});

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepositoryImpl(ref.watch(sessionRemoteDataSourceProvider));
});

final getTodaySessionsUseCaseProvider = Provider<GetTodaySessionsUseCase>((ref) {
  return GetTodaySessionsUseCase(ref.watch(sessionRepositoryProvider));
});

final openSessionUseCaseProvider = Provider<OpenSessionUseCase>((ref) {
  return OpenSessionUseCase(ref.watch(sessionRepositoryProvider));
});

final closeSessionUseCaseProvider = Provider<CloseSessionUseCase>((ref) {
  return CloseSessionUseCase(ref.watch(sessionRepositoryProvider));
});

final fetchQrTokenUseCaseProvider = Provider<FetchQrTokenUseCase>((ref) {
  return FetchQrTokenUseCase(ref.watch(sessionRepositoryProvider));
});
final getSessionAttendanceUseCaseProvider =
    Provider<GetSessionAttendanceUseCase>((ref) {
  return GetSessionAttendanceUseCase(ref.watch(sessionRepositoryProvider));
});

final adjustAttendanceUseCaseProvider = Provider<AdjustAttendanceUseCase>((ref) {
  return AdjustAttendanceUseCase(ref.watch(sessionRepositoryProvider));
});