import 'package:equatable/equatable.dart';

class QrToken extends Equatable {
  const QrToken({
    required this.value,
    required this.validFor,
    this.manualCode,
  });

  final String value;
  final String? manualCode;
  final Duration validFor;

  @override
  List<Object?> get props => [value, manualCode, validFor];
}