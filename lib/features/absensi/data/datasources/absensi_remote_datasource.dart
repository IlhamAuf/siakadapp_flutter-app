import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';

part 'absensi_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class AbsensiRemoteDataSource {
  @factoryMethod
  factory AbsensiRemoteDataSource(@Named('dio') Dio dio) = _AbsensiRemoteDataSource;

  @POST('/mahasiswa/absensi')
  Future<ApiResponse<dynamic>> absenMasuk(@Body() Map<String, dynamic> body);
}
