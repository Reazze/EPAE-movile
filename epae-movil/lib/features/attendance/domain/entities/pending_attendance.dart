import 'package:equatable/equatable.dart';

import 'mark_source.dart';
import 'qr_payload.dart';
import 'sync_status.dart';

class PendingAttendance extends Equatable {
  const PendingAttendance({
    required this.id,
    required this.payload,
    required this.source,
    required this.capturedAt,
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.deviceUid,
    this.syncStatus = SyncStatus.pending,
    this.attempts = 0,
    this.lastError,
  });

  final String id;
  final QrPayload payload;
  final MarkSource source;

  /// Hora del dispositivo: solo evidencia, no es la hora oficial.
  final DateTime capturedAt;
  final double latitude;
  final double longitude;
  final double accuracy;
  final String deviceUid;
  final SyncStatus syncStatus;
  final int attempts;
  final String? lastError;

  PendingAttendance copyWith({
    SyncStatus? syncStatus,
    int? attempts,
    String? lastError,
  }) {
    return PendingAttendance(
      id: id,
      payload: payload,
      source: source,
      capturedAt: capturedAt,
      latitude: latitude,
      longitude: longitude,
      accuracy: accuracy,
      deviceUid: deviceUid,
      syncStatus: syncStatus ?? this.syncStatus,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  List<Object?> get props => [
        id,
        payload,
        source,
        capturedAt,
        latitude,
        longitude,
        accuracy,
        deviceUid,
        syncStatus,
        attempts,
        lastError,
      ];
}