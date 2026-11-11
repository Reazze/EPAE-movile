import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/pending_attendance.dart';
import '../models/pending_attendance_model.dart';

class AttendanceLocalDataSource {
  const AttendanceLocalDataSource(this._box);

  final Box<String> _box;

  Future<void> save(PendingAttendance item) async {
    try {
      await _box.put(
        item.id,
        jsonEncode(PendingAttendanceModel.toLocalJson(item)),
      );
    } catch (_) {
      throw const CacheException('No se pudo guardar la marcación offline.');
    }
  }

  Future<List<PendingAttendance>> getAll() async {
    final items = <PendingAttendance>[];

    for (final key in _box.keys.toList()) {
      final raw = _box.get(key);
      if (raw == null) continue;
      try {
        items.add(
          PendingAttendanceModel.fromLocalJson(
            jsonDecode(raw) as Map<String, dynamic>,
          ),
        );
      } catch (_) {
        await _box.delete(key); // Ítem corrupto: se descarta.
      }
    }

    items.sort((a, b) => a.capturedAt.compareTo(b.capturedAt));
    return items;
  }

  Future<void> remove(String id) async {
    try {
      await _box.delete(id);
    } catch (_) {
      throw const CacheException('No se pudo eliminar el ítem de la cola.');
    }
  }

  Stream<int> watchCount() async* {
    yield _box.length;
    yield* _box.watch().map((_) => _box.length);
  }
}