import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../models/admin_pertemuan_model.dart';
import '../models/admin_jadwal_model.dart';

part 'admin_remote_datasource.g.dart';

@RestApi()
@injectable
abstract class AdminRemoteDataSource {
  @factoryMethod
  factory AdminRemoteDataSource(@Named('dio') Dio dio) = _AdminRemoteDataSource;

  // ========== JADWAL MANAGEMENT ==========

  @GET('/jadwal')
  Future<ApiResponse<List<AdminJadwalModel>>> getAllJadwal({
    @Query('tahun_akademik_id') int? tahunAkademikId,
    @Query('hari') String? hari,
  });
  
  @POST('/jadwal')
  Future<ApiResponse<dynamic>> createJadwal(@Body() Map<String, dynamic> body);

  @GET('/jadwal/kelas/{kelasId}')
  Future<ApiResponse<List<JadwalModel>>> getJadwalByKelas(@Path('kelasId') int kelasId);

  @PUT('/jadwal/{id}')
  Future<ApiResponse<dynamic>> updateJadwal(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/jadwal/{id}')
  Future<void> deleteJadwal(@Path('id') int id);

  // ========== PERTEMUAN MANAGEMENT ==========

  @GET('/pertemuan')
  Future<ApiResponse<List<AdminPertemuanModel>>> getPertemuanList({
    @Query('kelas_id') int? kelasId,
    @Query('tahun_akademik_id') int? tahunAkademikId,
  });

  @GET('/pertemuan/{id}')
  Future<ApiResponse<AdminPertemuanModel>> getPertemuanDetail(@Path('id') int id);

  @PUT('/pertemuan/{id}')
  Future<ApiResponse<dynamic>> updatePertemuan(@Path('id') int id, @Body() Map<String, dynamic> body);

  @POST('/pertemuan/{id}/restart')
  Future<ApiResponse<dynamic>> restartPertemuan(@Path('id') int id);

  @DELETE('/pertemuan/{id}')
  Future<void> cancelPertemuan(@Path('id') int id);
}
