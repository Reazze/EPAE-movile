import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/dio_client.dart';

enum SessionStatus { unknown, authenticated, unauthenticated, deviceBlocked }

enum UserRole { student, teacher }

class SessionState extends Equatable {
  const SessionState._(this.status, this.role);

  const SessionState.unknown() : this._(SessionStatus.unknown, null);
  const SessionState.unauthenticated()
      : this._(SessionStatus.unauthenticated, null);
  const SessionState.deviceBlocked()
      : this._(SessionStatus.deviceBlocked, null);
  const SessionState.authenticated(UserRole role)
      : this._(SessionStatus.authenticated, role);

  final SessionStatus status;
  final UserRole? role;

  @override
  List<Object?> get props => [status, role];
}

class SessionNotifier extends Notifier<SessionState> {
  @override
  SessionState build() {
    ref.listen<int>(sessionExpiredProvider, (_, __) => signOut());
    return const SessionState.unknown();
  }

  void authenticated(UserRole role) => state = SessionState.authenticated(role);
  void deviceBlocked() => state = const SessionState.deviceBlocked();
  void signOut() => state = const SessionState.unauthenticated();
}

final sessionProvider =
    NotifierProvider<SessionNotifier, SessionState>(SessionNotifier.new);