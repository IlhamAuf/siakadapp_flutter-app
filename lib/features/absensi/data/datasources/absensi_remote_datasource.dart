import 'dart:io';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/absensi_model.dart';
import '../models/pertemuan_model.dart';

part 'absensi_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class AbsensiRemoteDataSource {
  @factoryMethod
  factory AbsensiRemoteDataSource(@Named('dio') Dio dio) = _AbsensiRemoteDataSource;

  // Get available pertemuan sessions for student
  @GET('/my/pertemuan/available')
  Future<PertemuanListResponse> getAvailablePertemuan();

  // Submit attendance using pertemuan_id
  @POST('/my/absensi')
  @MultiPart()
  Future<void> absenMasuk({
    @Part(name: 'pertemuan_id') required int pertemuanId,
    @Part(name: 'status_kehadiran') required String statusKehadiran,
    @Part(name: 'latitude') required double latitude,
    @Part(name: 'longitude') required double longitude,
    @Part(name: 'foto') required File foto,
    @Part(name: 'catatan') String? catatan,
  });

  // Get student's attendance records by KRS
  @GET('/my/absensi/krs/{krsId}')
  Future<AbsensiResponse> getAbsensiByKrs(@Path('krsId') int krsId);

  // Get student's attendance statistics
  @GET('/my/absensi/stats')
  Future<AbsensiStatsResponse> getAbsensiStats(@Query('tahun_akademik_id') int? tahunAkademikId);

  // ========== DOSEN ENDPOINTS ==========
  
  // Check if there's an ongoing pertemuan for a class
  @GET('/dosen/pertemuan/ongoing')
  Future<ApiResponse<PertemuanModel?>> getOngoingPertemuan(@Query('kelas_id') int kelasId);

  // Start a new pertemuan session
  @POST('/dosen/pertemuan/start')
  Future<ApiResponse<PertemuanModel>> startPertemuan({
    @Body() required Map<String, dynamic> data,
  });

  // End a pertemuan session
  @POST('/dosen/pertemuan/{pertemuanId}/end')
  Future<ApiResponse<PertemuanModel>> endPertemuan(
    @Path('pertemuanId') int pertemuanId,
    @Body() Map<String, dynamic> data,
  );
}
