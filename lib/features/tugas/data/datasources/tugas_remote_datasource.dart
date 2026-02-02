import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/pengumpulan_model.dart';
import '../models/tugas_model.dart';

part 'tugas_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class TugasRemoteDataSource {
  @factoryMethod
  factory TugasRemoteDataSource(@Named('dio') Dio dio) = _TugasRemoteDataSource;

  @GET('/my/tugas')
  Future<ApiResponse<List<TugasModel>>> getTugasByMahasiswa();

  @GET('/my/tugas/{id}')
  Future<ApiResponse<TugasModel>> getTugasDetail(@Path('id') int id);

  @GET('/my/tugas/kelas/{id}')
  Future<ApiResponse<List<TugasModel>>> getTugasByKelas(@Path('id') int id);

  @GET('/dosen/tugas/{id}/submissions')
  Future<ApiResponse<List<PengumpulanModel>>> getTugasSubmissions(@Path('id') int id);

  @POST('/dosen/tugas')
  Future<ApiResponse<TugasModel>> createTugas(@Body() Map<String, dynamic> body);

  @POST('/my/tugas/{id}/submit')
  Future<ApiResponse<dynamic>> submitTugas(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @PUT('/dosen/tugas/submission/{id}/grade')
  Future<ApiResponse<dynamic>> gradeTugas(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );
}
