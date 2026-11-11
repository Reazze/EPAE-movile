import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  static final RegExp _dniPattern = RegExp(r'^\d{8}$');

  FutureEither<AuthSession> call({
    required String dni,
    required String password,
  }) async {
    final cleanDni = dni.trim();
    final errors = <String, List<String>>{};

    if (!_dniPattern.hasMatch(cleanDni)) {
      errors['dni'] = ['El DNI debe tener 8 dígitos.'];
    }
    if (password.isEmpty) {
      errors['password'] = ['Ingrese su contraseña.'];
    }
    if (errors.isNotEmpty) {
      return left(ValidationFailure('Datos inválidos.', fieldErrors: errors));
    }

    return _repository.login(dni: cleanDni, password: password);
  }
}