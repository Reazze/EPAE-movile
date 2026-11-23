import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/attendance_status.dart';

class AttendanceFilter extends Equatable {
  const AttendanceFilter({this.from, this.to, this.moduleId, this.status});

  final DateTime? from;
  final DateTime? to;
  final String? moduleId;
  final AttendanceStatus? status;

  bool get hasRange => from != null && to != null;
  bool get isEmpty =>
      from == null && to == null && moduleId == null && status == null;

  /// El resumen se calcula sin el filtro de estado.
  AttendanceFilter withoutStatus() =>
      AttendanceFilter(from: from, to: to, moduleId: moduleId);

  @override
  List<Object?> get props => [from, to, moduleId, status];
}