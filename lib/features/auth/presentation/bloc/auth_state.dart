part of 'auth_bloc.dart';

@immutable
final class AuthState extends Equatable {
  const AuthState({this.status = AuthenticationStatus.unknown});

  const AuthState.unknown() : status = AuthenticationStatus.unknown;

  final AuthenticationStatus status;

  @override
  List<Object?> get props => [status];
}
