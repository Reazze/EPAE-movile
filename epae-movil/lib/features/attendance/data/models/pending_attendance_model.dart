import '../../domain/entities/mark_source.dart';
import '../../domain/entities/pending_attendance.dart';
import '../../domain/entities/qr_payload.dart';
import '../../domain/entities/sync_status.dart';

abstract final class PendingAttendanceModel {
  static Map<String, dynamic> toLocalJson(PendingAttendance p) => {
        'id': p.id,
        'qr_payload': p.payload.value,
        'source': p.source.name,
        'captured_at': p.capturedAt.toUtc().toIso8601String(),
        'latitude': p.latitude,
        'longitude': p.longitude,
        'accuracy': p.accuracy,
        'device_uid': p.deviceUid,
        'sync_status': p.syncStatus.name,
        'attempts': p.attempts,
        'last_error': p.lastError,
      };

  /// Lanza si el JSON está corrupto (el datasource lo descarta).
  static PendingAttendance fromLocalJson(Map<String, dynamic> json) {
    final payload = QrPayload.tryParse(json['qr_payload'] as String?);
    if (payload == null) throw const FormatException('payload inválido');

    return PendingAttendance(
      id: json['id'] as String,
      payload: payload,
      source: MarkSource.values.byName(json['source'] as String),
      capturedAt: DateTime.parse(json['captured_at'] as String),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      accuracy: (json['accuracy'] as num).toDouble(),
      deviceUid: json['device_uid'] as String,
      syncStatus: SyncStatus.values.byName(json['sync_status'] as String),
      attempts: json['attempts'] as int? ?? 0,
      lastError: json['last_error'] as String?,
    );
  }

  static Map<String, dynamic> toSyncJson(PendingAttendance p) => {
        'client_id': p.id,
        'qr_payload': p.payload.value,
        'source': p.source.name,
        'captured_at': p.capturedAt.toUtc().toIso8601String(),
        'latitude': p.latitude,
        'longitude': p.longitude,
        'accuracy': p.accuracy,
        'device_uid': p.deviceUid,
      };
}