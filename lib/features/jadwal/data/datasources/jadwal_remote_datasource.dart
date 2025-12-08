import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/jadwal_model.dart';

part 'jadwal_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class JadwalRemoteDataSource {
  @factoryMethod
  factory JadwalRemoteDataSource(@Named('dio') Dio dio) = _JadwalRemoteDataSource;

  @GET('/my/jadwal')
  Future<JadwalResponse> getMyJadwal();

  // ========== ADMIN JADWAL ENDPOINTS (NEW v2.0) ==========

  @POST('/jadwal')
  Future<JadwalResponse> createJadwalAdmin(@Body() Map<String, dynamic> body);

  @GET('/jadwal/kelas/{kelasId}')
  Future<JadwalResponse> getJadwalByKelasAdmin(@Path('kelasId') int kelasId);

  @PUT('/jadwal/{id}')
  Future<JadwalResponse> updateJadwalAdmin(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/jadwal/{id}')
  Future<void> deleteJadwalAdmin(@Path('id') int id);
}

