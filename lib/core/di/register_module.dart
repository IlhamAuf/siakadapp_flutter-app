import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../network/dio_client.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  DioClient dioClient(AuthLocalDataSource authLocalDataSource) => 
      DioClient(authLocalDataSource);

  @Named('dio')
  Dio dio(DioClient client) => client.dio;

  @Named('chatDio')
  @lazySingleton
  Dio chatDio(AuthLocalDataSource authLocalDataSource) => 
      DioClient(authLocalDataSource, baseUrl: dotenv.env['CHAT_BASE_URL']).dio;
}
