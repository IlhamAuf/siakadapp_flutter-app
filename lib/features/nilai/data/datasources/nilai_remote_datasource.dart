import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/nilai_model.dart';
import '../models/grading_policy_model.dart';
import '../../../../core/network/api_response.dart';

part 'nilai_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class NilaiRemoteDataSource {
  @factoryMethod
  factory NilaiRemoteDataSource(@Named('dio') Dio dio) = _NilaiRemoteDataSource;

  @GET('/my/nilai')
  Future<NilaiResponse> getNilai(@Queries() Map<String, dynamic>? queries);

  @GET('/my/khs/{tahunAkademikId}')
  Future<KHSResponse> getKHS(@Path('tahunAkademikId') int tahunAkademikId);

  @GET('/my/transkrip')
  Future<TranskripResponse> getTranskrip();

  // ========== DOSEN NILAI ENDPOINTS (NEW v2.0) ==========
  
  /// Input nilai untuk satu mahasiswa
  @POST('/dosen/nilai/input')
  Future<NilaiResponse> inputNilai(@Body() Map<String, dynamic> body);

  /// Update nilai mahasiswa yang sudah ada
  @PUT('/dosen/nilai/{krsId}')
  Future<NilaiResponse> updateNilai(
    @Path('krsId') int krsId,
    @Body() Map<String, dynamic> body,
  );

  /// Get semua nilai mahasiswa dalam satu kelas
  @GET('/dosen/nilai/kelas/{kelasId}')
  Future<NilaiKelasResponse> getNilaiByKelas(@Path('kelasId') int kelasId);

  /// Bulk input nilai untuk multiple mahasiswa sekaligus
  @POST('/dosen/nilai/bulk')
  Future<NilaiBulkResponse> bulkInputNilai(@Body() dynamic body);

  // ========== GRADING POLICY (v2.0) ==========
  
  @GET('/dosen/kelas/{kelasId}/grading-policy')
  Future<ApiResponse<GradingPolicyModel>> getGradingPolicy(@Path('kelasId') int kelasId);

  @PUT('/dosen/kelas/{kelasId}/grading-policy')
  Future<ApiResponse<GradingPolicyModel>> updateGradingPolicy(
    @Path('kelasId') int kelasId, 
    @Body() Map<String, dynamic> body
  );
}
