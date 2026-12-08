import 'package:equatable/equatable.dart';

enum AlertLevel { warning, critical }

class AttendanceAlert extends Equatable {
  const AttendanceAlert({
    required this.level,
    required this.overallRate,
    this.modules = const [],
  });

  final AlertLevel level;
  final double overallRate;

  /// Módulos que originan la alerta.
  final List<String> modules;

  @override
  List<Object?> get props => [level, overallRate, modules];
}