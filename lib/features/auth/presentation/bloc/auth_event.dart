part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String username;
  final String password;

  const LoginRequested({
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [username, password];
}

class LogoutRequested extends AuthEvent {}

class CheckAuthStatus extends AuthEvent {}

class RegisterMahasiswaRequested extends AuthEvent {
  final int mahasiswaId;
  final String username;
  final String password;

  const RegisterMahasiswaRequested({
    required this.mahasiswaId,
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [mahasiswaId, username, password];
}

class RegisterDosenRequested extends AuthEvent {
  final int dosenId;
  final String username;
  final String password;

  const RegisterDosenRequested({
    required this.dosenId,
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [dosenId, username, password];
}
