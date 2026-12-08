import 'package:equatable/equatable.dart';

import '../../../../core/router/session_state.dart';
import 'profile_details.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.dni,
    required this.fullName,
    required this.role,
    required this.details,
    this.email,
    this.phone,
    this.birthDate,
    this.address,
    this.hasPhoto = false,
  });

  final String id;
  final String dni;
  final String fullName;
  final UserRole role;
  final String? email;
  final String? phone;
  final DateTime? birthDate;
  final String? address;
  final bool hasPhoto;
  final ProfileDetails details;

  @override
  List<Object?> get props => [
        id,
        dni,
        fullName,
        role,
        email,
        phone,
        birthDate,
        address,
        hasPhoto,
        details,
      ];
}