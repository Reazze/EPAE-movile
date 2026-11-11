import 'package:equatable/equatable.dart';

import 'user.dart';

class AuthSession extends Equatable {
  const AuthSession({required this.user, this.deviceJustBound = false});

  final User user;
  final bool deviceJustBound;

  @override
  List<Object?> get props => [user, deviceJustBound];
}