import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc({required this.repository}) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<CheckAuthStatus>(_onCheckAuthStatus);
    on<RegisterMahasiswaRequested>(_onRegisterMahasiswa);
    on<RegisterDosenRequested>(_onRegisterDosen);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await repository.login(event.username, event.password);

    result.fold(
      (failure) => emit(AuthFailure(_mapFailureToMessage(failure))),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await repository.logout();
    emit(Unauthenticated());
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    final isLoggedInResult = await repository.isLoggedIn();

    await isLoggedInResult.fold(
      (failure) async => emit(Unauthenticated()),
      (isLoggedIn) async {
        if (isLoggedIn) {
          final userResult = await repository.getCurrentUser();
          userResult.fold(
            (failure) => emit(Unauthenticated()),
            (user) {
              if (user != null) {
                emit(AuthSuccess(user));
              } else {
                emit(Unauthenticated());
              }
            },
          );
        } else {
          emit(Unauthenticated());
        }
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is NetworkFailure) {
      return failure.message;
    } else if (failure is UnauthorizedFailure) {
      return failure.message;
    } else if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is ValidationFailure) {
      return failure.message;
    }
    return 'Terjadi kesalahan';
  }

  Future<void> _onRegisterMahasiswa(
    RegisterMahasiswaRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await repository.registerMahasiswa(
      mahasiswaId: event.mahasiswaId,
      username: event.username,
      password: event.password,
    );

    result.fold(
      (failure) => emit(AuthFailure(_mapFailureToMessage(failure))),
      (user) => emit(RegistrationSuccess(
        user: user,
        message: 'Registrasi berhasil! Silakan login dengan akun Anda.',
      )),
    );
  }

  Future<void> _onRegisterDosen(
    RegisterDosenRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await repository.registerDosen(
      dosenId: event.dosenId,
      username: event.username,
      password: event.password,
    );

    result.fold(
      (failure) => emit(AuthFailure(_mapFailureToMessage(failure))),
      (user) => emit(RegistrationSuccess(
        user: user,
        message: 'Registrasi berhasil! Silakan login dengan akun Anda.',
      )),
    );
  }
}
