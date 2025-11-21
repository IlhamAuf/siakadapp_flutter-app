import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/change_password_request.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';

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
}
