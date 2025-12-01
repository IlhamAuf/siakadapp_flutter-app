part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserModel user;

  const AuthSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class Unauthenticated extends AuthState {}

class RegistrationSuccess extends AuthState {
  final UserModel user;
  final String message;

  const RegistrationSuccess({
    required this.user,
    required this.message,
  });

  @override
  List<Object?> get props => [user, message];
}
