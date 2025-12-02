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

part 'dosen_remote_datasource.g.dart';

@RestApi()
@injectable
abstract class DosenRemoteDataSource {
  @factoryMethod
  factory DosenRemoteDataSource(@Named('dio') Dio dio) = _DosenRemoteDataSource;

  @GET('/dosen/kelas')
  Future<ApiResponse<List<KelasModel>>> getDosenKelas();

  @GET('/my/profile')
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
}
