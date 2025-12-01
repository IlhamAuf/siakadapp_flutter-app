import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/user_model.dart';

/// Auth repository interface
abstract class AuthRepository {
  Future<Either<Failure, UserModel>> login(String username, String password);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, UserModel?>> getCurrentUser();
  Future<Either<Failure, bool>> isLoggedIn();
  Future<Either<Failure, void>> changePassword(
    String oldPassword,
    String newPassword,
  );
  Future<Either<Failure, String?>> getToken();
  
  /// Register new mahasiswa account
  Future<Either<Failure, UserModel>> registerMahasiswa({
    required int mahasiswaId,
    required String username,
    required String password,
  });
  
  /// Register new dosen account
  Future<Either<Failure, UserModel>> registerDosen({
    required int dosenId,
    required String username,
    required String password,
  });
}
