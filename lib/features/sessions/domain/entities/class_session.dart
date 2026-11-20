import 'package:equatable/equatable.dart';

import 'session_status.dart';

class ClassSession extends Equatable {
  const ClassSession({
    required this.id,
    required this.moduleName,
    required this.startsAt,
    required this.endsAt,
    required this.status,
    this.classroom,
  });

  final String id;
  final String moduleName;
  final String? classroom;
  final DateTime startsAt;
  final DateTime endsAt;
  final SessionStatus status;

  @override
  List<Object?> get props =>
      [id, moduleName, classroom, startsAt, endsAt, status];
}