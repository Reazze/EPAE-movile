import 'package:equatable/equatable.dart';

import '../../../../core/router/session_state.dart';

class User extends Equatable {
  const User({
    required this.id,
    required this.dni,
    required this.fullName,
    required this.role,
    this.email,
  });

  final String id;
  final String dni;
  final String fullName;
  final UserRole role;
  final String? email;

  @override
  List<Object?> get props => [id, dni, fullName, role, email];
}