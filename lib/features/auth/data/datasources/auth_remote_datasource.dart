import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/change_password_request.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_mahasiswa_request.dart';
import '../models/register_dosen_request.dart';
import '../models/register_response.dart';

part 'auth_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class AuthRemoteDataSource {
  @factoryMethod
  factory AuthRemoteDataSource(@Named('dio') Dio dio) = _AuthRemoteDataSource;

  @POST('/auth/login')
  Future<LoginResponse> login(
    @Body() LoginRequest request,
  );

  @PUT('/auth/change-password')
  Future<void> changePassword(
    @Body() ChangePasswordRequest request,
  );
  
  @POST('/auth/register/mahasiswa')
  Future<RegisterResponse> registerMahasiswa(
    @Body() RegisterMahasiswaRequest request,
  );
  
  @POST('/auth/register/dosen')
  Future<RegisterResponse> registerDosen(
    @Body() RegisterDosenRequest request,
  );
}
