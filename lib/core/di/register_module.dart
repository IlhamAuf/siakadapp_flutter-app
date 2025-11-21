import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../network/dio_client.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  DioClient get dioClient => DioClient();

  @Named('dio')
  Dio dio(DioClient client) => client.dio;
}
