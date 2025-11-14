part of 'auth_bloc.dart';

@immutable
base class AuthEvent {
  const AuthEvent();

  factory AuthEvent.getStatus() => const _AuthEvent$GetStatus();
}

final class _AuthEvent$GetStatus extends AuthEvent {
  const _AuthEvent$GetStatus();
}
