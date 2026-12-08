import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/mark_result.dart';
import '../entities/mark_source.dart';
import '../entities/pending_attendance.dart';
import '../entities/qr_payload.dart';
import '../entities/sync_summary.dart';

abstract interface class AttendanceRepository {
  /// Valida entorno (GPS/antifraude), envía al servidor o encola offline.
  FutureEither<MarkResult> markAttendance({
    required QrPayload payload,
    required MarkSource source,
  });

  /// Sincroniza por lotes la cola offline (idempotente).
  FutureEither<SyncSummary> syncPending();

  FutureEither<List<PendingAttendance>> getPendingQueue();

  FutureEither<Unit> discardPending(String id);

  Stream<int> watchPendingCount();
}