import 'dart:math' as math;

import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/device_info_service.dart';
import '../../../../core/utils/location_service.dart';
import '../../domain/entities/mark_result.dart';
import '../../domain/entities/mark_source.dart';
import '../../domain/entities/pending_attendance.dart';
import '../../domain/entities/qr_payload.dart';
import '../../domain/entities/sync_status.dart';
import '../../domain/entities/sync_summary.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../datasources/attendance_local_datasource.dart';
import '../datasources/attendance_remote_datasource.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl({
    required AttendanceRemoteDataSource remote,
    required AttendanceLocalDataSource local,
    required LocationService location,
    required DeviceInfoService device,
    required NetworkInfo network,
    required Uuid uuid,
  })  : _remote = remote,
        _local = local,
        _location = location,
        _device = device,
        _network = network,
        _uuid = uuid;

  final AttendanceRemoteDataSource _remote;
  final AttendanceLocalDataSource _local;
  final LocationService _location;
  final DeviceInfoService _device;
  final NetworkInfo _network;
  final Uuid _uuid;

  static bool _isTransient(Object error) =>
      error is NetworkException ||
      error is TimeoutAppException ||
      (error is ServerException && (error.statusCode ?? 0) >= 500);

  @override
  FutureEither<MarkResult> markAttendance({
    required QrPayload payload,
    required MarkSource source,
  }) async {
    try {
      final position = await _location.getCurrentPosition();
      final deviceUid = await _device.getDeviceUid();
      final clientId = _uuid.v4();
      final capturedAt = DateTime.now().toUtc();

      final queue = await _local.getAll();
      if (queue.any((p) => p.payload == payload)) {
        return left(
          const ValidationFailure(
            'Esta marcación ya está pendiente de sincronizar.',
          ),
        );
      }

      if (await _network.isConnected) {
        try {
          final record = await _remote.mark(
            clientId: clientId,
            payload: payload,
            source: source,
            position: position,
            capturedAt: capturedAt,
          );
          return right(MarkedOnline(record));
        } catch (e) {
          final error = unwrapException(e);
          if (!_isTransient(error)) return left(mapExceptionToFailure(error));
        }
      }

      final pending = PendingAttendance(
        id: clientId,
        payload: payload,
        source: source,
        capturedAt: capturedAt,
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        deviceUid: deviceUid,
      );
      await _local.save(pending);
      return right(QueuedOffline(pending));
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<SyncSummary> syncPending() async {
    try {
      final all = await _local.getAll();
      final pending =
          all.where((p) => p.syncStatus == SyncStatus.pending).toList();
      if (pending.isEmpty) return right(const SyncSummary.empty());

      if (!await _network.isConnected) return left(const NetworkFailure());

      var synced = 0;
      var failed = 0;

      for (var i = 0; i < pending.length; i += AppConfig.syncBatchSize) {
        final batch = pending.sublist(
          i,
          math.min(i + AppConfig.syncBatchSize, pending.length),
        );

        try {
          final results = await _remote.sync(batch);

          for (final item in batch) {
            final result = results[item.id];

            if (result == null) {
              await _registerAttempt(item, 'Sin respuesta del servidor.');
            } else if (result.accepted) {
              await _local.remove(item.id);
              synced++;
            } else {
              await _local.save(
                item.copyWith(
                  syncStatus: SyncStatus.failed,
                  attempts: item.attempts + 1,
                  lastError: result.message ?? 'Rechazada por el servidor.',
                ),
              );
              failed++;
            }
          }
        } catch (e) {
          final error = unwrapException(e);
          if (error is UnauthorizedException ||
              error is DeviceMismatchException) {
            return left(mapExceptionToFailure(error));
          }
          for (final item in batch) {
            await _registerAttempt(item, 'Error de conexión.');
          }
          break; // Detiene el resto: se reintentará en la próxima conexión.
        }
      }

      final remaining = (await _local.getAll())
          .where((p) => p.syncStatus == SyncStatus.pending)
          .length;
      return right(
        SyncSummary(synced: synced, failed: failed, remaining: remaining),
      );
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  Future<void> _registerAttempt(PendingAttendance item, String reason) {
    final attempts = item.attempts + 1;
    return _local.save(
      item.copyWith(
        attempts: attempts,
        lastError: reason,
        syncStatus: attempts >= AppConfig.syncMaxRetries
            ? SyncStatus.failed
            : SyncStatus.pending,
      ),
    );
  }

  @override
  FutureEither<List<PendingAttendance>> getPendingQueue() async {
    try {
      return right(await _local.getAll());
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<Unit> discardPending(String id) async {
    try {
      await _local.remove(id);
      return right(unit);
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  Stream<int> watchPendingCount() => _local.watchCount();
}