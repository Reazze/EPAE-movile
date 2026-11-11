import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../../justification/domain/entities/justification_status.dart';
import '../../domain/entities/history_item.dart';
import '../../domain/entities/history_page.dart';

abstract final class HistoryPageModel {
  static HistoryPage fromJson(Map<String, dynamic> json) {
    final items = (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(_item)
        .toList();

    final meta = json['meta'] is Map<String, dynamic>
        ? json['meta'] as Map<String, dynamic>
        : json;
    final current = (meta['current_page'] as num?)?.toInt() ?? 1;
    final last = (meta['last_page'] as num?)?.toInt() ?? current;

    return HistoryPage(items: items, page: current, hasMore: current < last);
  }

  static HistoryItem _item(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'].toString(),
      moduleName: json['module_name'] as String? ?? '—',
      status: AttendanceStatusMapper.fromApi(json['status'] as String?),
      sessionDate: DateTime.parse(json['session_date'] as String),
      markedAt: DateTime.tryParse(json['marked_at'] as String? ?? '')?.toLocal(),
      syncStatus: SyncStatusMapper.fromApi(json['sync_status'] as String?),
      justification: _justification(json['justification_status'] as String?),
    );
  }

  static JustificationStatus? _justification(String? value) =>
      switch (value?.toUpperCase()) {
        'PENDING' => JustificationStatus.pending,
        'APPROVED' => JustificationStatus.approved,
        'REJECTED' => JustificationStatus.rejected,
        _ => null,
      };
}