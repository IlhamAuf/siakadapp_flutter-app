import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/mahasiswa_model.dart';
import '../models/mahasiswa_request.dart';
import '../models/update_profile_request.dart';

part 'mahasiswa_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class MahasiswaRemoteDataSource {
  @factoryMethod
  factory MahasiswaRemoteDataSource(@Named('dio') Dio dio) =
      _MahasiswaRemoteDataSource;

  @GET('/mahasiswa')
  Future<MahasiswaResponse> getAllMahasiswa({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('q') String? query,
  });

  @GET('/my/profile')
  Future<SingleMahasiswaResponse> getProfile();

  @GET('/mahasiswa/{id}')
  Future<MahasiswaModel> getMahasiswaById(@Path('id') int id);

  @GET('/mahasiswa/prodi/{prodi_id}')
  Future<MahasiswaResponse> getMahasiswaByProdi(
    @Path('prodi_id') int prodiId,
  );

  @GET('/mahasiswa/angkatan/{angkatan}')
  Future<MahasiswaResponse> getMahasiswaByAngkatan(
    @Path('angkatan') int angkatan,
  );

  @POST('/mahasiswa')
  Future<SingleMahasiswaResponse> createMahasiswa(@Body() MahasiswaRequest request);

  @PUT('/mahasiswa/{id}')
  Future<SingleMahasiswaResponse> updateMahasiswa(
    @Path('id') int id,
    @Body() MahasiswaRequest request,
  );

  @PATCH('/my/profile')
  Future<SingleMahasiswaResponse> updateProfile(
    @Body() UpdateProfileRequest request,
  );

  @DELETE('/mahasiswa/{id}')
  Future<void> deleteMahasiswa(@Path('id') int id);
}
