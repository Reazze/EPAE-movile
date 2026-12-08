import '../../../../core/errors/exceptions.dart';
import '../../../../core/router/session_state.dart';
import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.dni,
    required super.fullName,
    required super.role,
    super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      dni: json['dni'].toString(),
      fullName: (json['full_name'] ?? json['name']).toString(),
      role: UserModel.parseRole(json['role']),
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'dni': dni,
        'full_name': fullName,
        'role': role.name,
        'email': email,
      };

    static UserRole parseRole(Object? raw) {
    final value = (raw is Map ? raw['name'] : raw)?.toString().toLowerCase();
    return switch (value) {
      'student' || 'estudiante' || 'alumno' => UserRole.student,
      'teacher' || 'docente' || 'profesor' => UserRole.teacher,
      _ => throw const ServerException('Rol de usuario no soportado.'),
    };
  }
}