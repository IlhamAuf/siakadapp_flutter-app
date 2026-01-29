import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../models/admin_pertemuan_model.dart';
import '../models/admin_jadwal_model.dart';
import '../models/ruangan_model.dart';
import '../models/ruangan_detail_model.dart';
import '../models/conflict_check_model.dart';

part 'admin_remote_datasource.g.dart';

@RestApi()
@injectable
abstract class AdminRemoteDataSource {
  @factoryMethod
  factory AdminRemoteDataSource(@Named('dio') Dio dio) = _AdminRemoteDataSource;

  // ========== JADWAL MANAGEMENT ==========

  @GET('/admin/jadwal')
  Future<ApiResponse<List<AdminJadwalModel>>> getAllJadwal({
    @Query('tahun_akademik_id') int? tahunAkademikId,
    @Query('hari') String? hari,
  });
  
  @POST('/admin/jadwal')
  Future<ApiResponse<dynamic>> createJadwal(@Body() Map<String, dynamic> body);

  @GET('/admin/jadwal/kelas/{kelasId}')
  Future<ApiResponse<List<JadwalModel>>> getJadwalByKelas(@Path('kelasId') int kelasId);

  @PUT('/admin/jadwal/{id}')
  Future<ApiResponse<dynamic>> updateJadwal(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/admin/jadwal/{id}')
  Future<void> deleteJadwal(@Path('id') int id);

  // ========== PERTEMUAN MANAGEMENT ==========

  @GET('/admin/pertemuan')
  Future<ApiResponse<List<AdminPertemuanModel>>> getPertemuanList({
    @Query('kelas_id') int? kelasId,
    @Query('tahun_akademik_id') int? tahunAkademikId,
  });

  @GET('/admin/pertemuan/{id}')
  Future<ApiResponse<AdminPertemuanModel>> getPertemuanDetail(@Path('id') int id);

  @PUT('/admin/pertemuan/{id}')
  Future<ApiResponse<dynamic>> updatePertemuan(@Path('id') int id, @Body() Map<String, dynamic> body);

  @POST('/admin/pertemuan')
  Future<ApiResponse<dynamic>> createPertemuan(@Body() Map<String, dynamic> body);

  @POST('/admin/pertemuan/bulk')
  Future<ApiResponse<dynamic>> generatePertemuanBulk(@Body() Map<String, dynamic> body);

  @POST('/admin/pertemuan/{id}/restart')
  Future<ApiResponse<dynamic>> restartPertemuan(@Path('id') int id);

  @DELETE('/admin/pertemuan/{id}')
  Future<void> cancelPertemuan(@Path('id') int id);

  // ========== RUANGAN MANAGEMENT ==========

  @GET('/ruangan')
  Future<ApiResponse<List<RuanganDetailModel>>> getAllRuangan({
    @Query('active_only') bool? activeOnly,
  });

  @GET('/ruangan/available')
  Future<ApiResponse<List<RuanganModel>>> getAvailableRuangan();

  @POST('/ruangan')
  Future<ApiResponse<dynamic>> createRuangan(@Body() Map<String, dynamic> body);

  @PUT('/ruangan/{id}')
  Future<ApiResponse<dynamic>> updateRuangan(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/ruangan/{id}')
  Future<void> deleteRuangan(@Path('id') int id);

  @POST('/ruangan/check-conflict')
  Future<ApiResponse<ConflictCheckModel>> checkRuanganConflict(@Body() Map<String, dynamic> body);
}
