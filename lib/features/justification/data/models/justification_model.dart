import '../../../../core/network/json_utils.dart';
import '../../domain/entities/justification.dart';
import '../../domain/entities/justification_status.dart';
import 'justification_status_mapper.dart';

abstract final class JustificationModel {
  static Justification fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    return Justification(
      id: data['id'].toString(),
      attendanceId: data['attendance_id'].toString(),
      status: JustificationStatusMapper.fromApi(data['status'] as String?) ??
          JustificationStatus.pending,
      reason: data['reason'] as String? ?? '',
      createdAt:
          DateTime.tryParse(data['created_at'] as String? ?? '')?.toLocal() ??
              DateTime.now(),
    );
  }
}