import 'package:equatable/equatable.dart';

class AttendanceCounts extends Equatable {
  const AttendanceCounts({
    required this.onTimeCount,
    required this.lateCount,
    required this.absentCount,
  });

  const AttendanceCounts.zero()
      : this(onTimeCount: 0, lateCount: 0, absentCount: 0);

  final int onTimeCount;
  final int lateCount;
  final int absentCount;

  int get total => onTimeCount + lateCount + absentCount;

  /// % de asistencia (puntual + tardanza) sobre el total, de 0 a 100.
  double get attendanceRate =>
      total == 0 ? 0 : (onTimeCount + lateCount) * 100 / total;

  /// % de puntualidad sobre el total, de 0 a 100.
  double get punctualityRate => total == 0 ? 0 : onTimeCount * 100 / total;

  @override
  List<Object?> get props => [onTimeCount, lateCount, absentCount];
}  