import 'package:equatable/equatable.dart';

import 'justification_status.dart';

class Justification extends Equatable {
  const Justification({
    required this.id,
    required this.attendanceId,
    required this.status,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String attendanceId;
  final JustificationStatus status;
  final String reason;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, attendanceId, status, reason, createdAt];
}