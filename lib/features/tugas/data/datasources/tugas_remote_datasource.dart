import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/tugas_model.dart';

part 'tugas_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class TugasRemoteDataSource {
  @factoryMethod
  factory TugasRemoteDataSource(@Named('dio') Dio dio) = _TugasRemoteDataSource;

  @POST('/dosen/tugas')
  Future<ApiResponse<TugasModel>> createTugas(@Body() Map<String, dynamic> body);

  @POST('/mahasiswa/tugas/{id}/submit')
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
