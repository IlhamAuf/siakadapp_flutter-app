import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../../krs/data/models/krs_model.dart';
import '../models/dosen_absensi_model.dart';

part 'dosen_remote_datasource.g.dart';

@RestApi()
@injectable
abstract class DosenRemoteDataSource {
  @factoryMethod
  factory DosenRemoteDataSource(@Named('dio') Dio dio) = _DosenRemoteDataSource;

  @GET('/dosen/kelas')
  Future<ApiResponse<List<KelasModel>>> getDosenKelas();

  @GET('/dosen/profile')
  Future<SingleDosenResponse> getProfile();

  @GET('/dosen/jadwal/kelas/{kelasId}')
  Future<ApiResponse<List<JadwalModel>>> getJadwalByKelas(@Path('kelasId') int kelasId);

  // Tugas Management
  @GET('/dosen/tugas/kelas/{kelasId}')
  Future<ApiResponse<List<dynamic>>> getTugasByKelas(@Path('kelasId') int kelasId); // Need TugasModel

  @GET('/dosen/tugas/{tugasId}/submissions')
  Future<ApiResponse<List<dynamic>>> getSubmissionsByTugas(@Path('tugasId') int tugasId); // Need SubmissionModel

  @POST('/dosen/tugas')
  Future<ApiResponse<dynamic>> createTugas(@Body() Map<String, dynamic> body);

  @PUT('/dosen/tugas/submission/{id}/grade')
  Future<ApiResponse<dynamic>> gradeSubmission(@Path('id') int id, @Body() Map<String, dynamic> body);

  // Perwalian
  @GET('/dosen/krs')
  Future<ApiResponse<List<dynamic>>> getAllKrs(); // Need KrsModel

  @PUT('/dosen/krs/{id}/approve')
  Future<ApiResponse<dynamic>> approveKrs(@Path('id') int id, @Body() Map<String, dynamic> body);

  @POST('/dosen/jadwal')
  Future<ApiResponse<dynamic>> createJadwal(@Body() Map<String, dynamic> body);

  // ========== NEW ENDPOINTS v2.0 ==========

  // Jadwal Management (UPDATE/DELETE)
  @PUT('/dosen/jadwal/{id}')
  Future<ApiResponse<dynamic>> updateJadwal(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/dosen/jadwal/{id}')
  Future<void> deleteJadwal(@Path('id') int id);

  // Tugas Management (Complete CRUD)
  @GET('/dosen/tugas/{id}')
  Future<ApiResponse<dynamic>> getTugasById(@Path('id') int id);

  @PUT('/dosen/tugas/{id}')
  Future<ApiResponse<dynamic>> updateTugas(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/dosen/tugas/{id}')
  Future<void> deleteTugas(@Path('id') int id);

  // Dosen Profile Management
  @GET('/dosen/profile')
  Future<SingleDosenResponse> getDosenProfile();

  @PATCH('/dosen/profile')
  Future<SingleDosenResponse> updateDosenProfile(@Body() Map<String, dynamic> body);

  // Dosen Helper Endpoints
  @GET('/dosen/mahasiswa/bimbingan')
  Future<ApiResponse<List<dynamic>>> getMahasiswaBimbingan();

  @GET('/dosen/jadwal/saya')
  Future<ApiResponse<List<JadwalModel>>> getMyTeachingSchedule();

  // ========== VALIDASI ABSENSI ENDPOINTS ==========

  /// Get list of attendance for a specific meeting
  @GET('/dosen/absensi/pertemuan/{pertemuanId}')
  Future<DosenAbsensiListResponse> getAbsensiByPertemuan(@Path('pertemuanId') int pertemuanId);

  /// Validate single attendance
  @PUT('/dosen/absensi/{absensiId}/validate')
  Future<ApiResponse<dynamic>> validateAbsensi(
    @Path('absensiId') int absensiId,
    @Body() Map<String, dynamic> body,
  );

  /// Bulk validate multiple attendances
  @POST('/dosen/absensi/bulk-validate')
  Future<ApiResponse<dynamic>> bulkValidateAbsensi(@Body() Map<String, dynamic> body);
}

