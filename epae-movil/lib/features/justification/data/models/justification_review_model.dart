import '../../../../core/network/json_utils.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/justification_status.dart';
import 'justification_status_mapper.dart';

abstract final class JustificationReviewModel {
  static JustificationReview fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    final student = data['student'] as Map<String, dynamic>? ?? const {};

    return JustificationReview(
      id: data['id'].toString(),
      studentName: student['full_name'] as String? ?? '—',
      studentDni: student['dni']?.toString() ?? '—',
      moduleName: data['module_name'] as String? ?? '—',
      sessionDate: DateTime.parse(data['session_date'] as String),
      attendanceStatus:
          AttendanceStatusMapper.fromApi(data['attendance_status'] as String?),
      reason: data['reason'] as String? ?? '',
      submittedAt: DateTime.parse(data['created_at'] as String).toLocal(),
      status: JustificationStatusMapper.fromApi(data['status'] as String?) ??
          JustificationStatus.pending,
      hasAttachment: data['has_attachment'] == true,
      reviewComment: data['review_comment'] as String?,
      reviewedAt:
          DateTime.tryParse(data['reviewed_at'] as String? ?? '')?.toLocal(),
    );
  }

  static List<JustificationReview> listFromJson(Map<String, dynamic> json) {
    return (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(fromJson)
        .toList();
  }
}