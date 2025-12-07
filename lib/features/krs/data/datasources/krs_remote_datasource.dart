import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/krs_model.dart';

part 'krs_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class KrsRemoteDataSource {
  @factoryMethod
  factory KrsRemoteDataSource(@Named('dio') Dio dio) = _KrsRemoteDataSource;

  @GET('/krs')
  Future<ApiResponse<List<KrsModel>>> getAllKrs();

  @GET('/krs/{id}')
  Future<ApiResponse<KrsModel>> getKrsById(@Path('id') int id);

  @GET('/krs/mahasiswa/{mahasiswaId}')
  Future<ApiResponse<List<KrsModel>>> getKrsByMahasiswa(@Path('mahasiswaId') int mahasiswaId);

  @GET('/my/krs/saya/{mahasiswaId}')
  Future<ApiResponse<List<KrsModel>>> getStudentKrs(@Path('mahasiswaId') int mahasiswaId);

  @POST('/mahasiswa/krs')
  Future<ApiResponse<KrsModel>> createKrs(@Body() Map<String, dynamic> body);

  @POST('/my/krs')
  Future<ApiResponse<KrsModel>> createStudentKrs(@Body() Map<String, dynamic> body);

  @PUT('/dosen/krs/{id}/approve')
  Future<ApiResponse<KrsModel>> approveKrs(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE('/krs/{id}')
  Future<ApiResponse<dynamic>> deleteKrs(@Path('id') int id);

  @DELETE('/my/krs/{id}')
  Future<ApiResponse<dynamic>> deleteStudentKrs(@Path('id') int id);
}
