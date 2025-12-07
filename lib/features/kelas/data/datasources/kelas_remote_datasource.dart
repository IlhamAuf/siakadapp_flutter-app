import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/kelas_model.dart';

part 'kelas_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class KelasRemoteDataSource {
  @factoryMethod
  factory KelasRemoteDataSource(@Named('dio') Dio dio) = _KelasRemoteDataSource;

  @GET('/kelas')
  Future<ApiResponse<List<KelasModel>>> getKelas({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
  });

  @GET('/my/kelas')
  Future<ApiResponse<List<KelasModel>>> getStudentKelas();

  @GET('/kelas/{id}')
  Future<ApiResponse<KelasModel>> getKelasById(@Path('id') int id);

  @POST('/kelas')
  Future<ApiResponse<KelasModel>> createKelas(@Body() Map<String, dynamic> body);

  @PUT('/kelas/{id}')
  Future<ApiResponse<KelasModel>> updateKelas(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE('/kelas/{id}')
  Future<ApiResponse<dynamic>> deleteKelas(@Path('id') int id);
}
