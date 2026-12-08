import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/json_utils.dart';
import '../../domain/entities/class_session.dart';
import '../../domain/entities/session_status.dart';

abstract final class ClassSessionModel {
  static ClassSession fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    return _fromMap(data);
  }

  static List<ClassSession> listFromJson(Map<String, dynamic> json) {
    return (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(_fromMap)
        .toList();
  }

  static ClassSession _fromMap(Map<String, dynamic> map) {
    return ClassSession(
      id: map['id'].toString(),
      moduleName: map['module_name'] as String? ?? '—',
      classroom: map['classroom'] as String?,
      startsAt: DateTime.parse(map['starts_at'] as String).toLocal(),
      endsAt: DateTime.parse(map['ends_at'] as String).toLocal(),
      status: switch ((map['status'] as String?)?.toUpperCase()) {
        'SCHEDULED' => SessionStatus.scheduled,
        'OPEN' => SessionStatus.open,
        'CLOSED' => SessionStatus.closed,
        _ => throw const ServerException('Estado de sesión desconocido.'),
      },
    );
  }
}