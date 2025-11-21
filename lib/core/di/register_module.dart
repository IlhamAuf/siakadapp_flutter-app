import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../network/dio_client.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  DioClient dioClient(AuthLocalDataSource authLocalDataSource) => 
      DioClient(authLocalDataSource);

  @Named('dio')
  Dio dio(DioClient client) => client.dio;
}
