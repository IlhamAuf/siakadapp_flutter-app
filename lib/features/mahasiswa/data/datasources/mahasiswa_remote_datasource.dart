import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/mahasiswa_model.dart';
import '../models/mahasiswa_request.dart';

part 'mahasiswa_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class MahasiswaRemoteDataSource {
  @factoryMethod
  factory MahasiswaRemoteDataSource(@Named('dio') Dio dio) =
      _MahasiswaRemoteDataSource;

  @GET('/mahasiswa')
  Future<List<MahasiswaModel>> getAllMahasiswa();

  @GET('/mahasiswa/{id}')
  Future<MahasiswaModel> getMahasiswaById(@Path('id') int id);

  @GET('/mahasiswa/prodi/{prodi_id}')
  Future<List<MahasiswaModel>> getMahasiswaByProdi(
    @Path('prodi_id') int prodiId,
  );

  @GET('/mahasiswa/angkatan/{angkatan}')
  Future<List<MahasiswaModel>> getMahasiswaByAngkatan(
    @Path('angkatan') int angkatan,
  );

  @POST('/mahasiswa')
  Future<MahasiswaModel> createMahasiswa(@Body() MahasiswaRequest request);

  @PUT('/mahasiswa/{id}')
  Future<MahasiswaModel> updateMahasiswa(
    @Path('id') int id,
    @Body() MahasiswaRequest request,
  );

  @DELETE('/mahasiswa/{id}')
  Future<void> deleteMahasiswa(@Path('id') int id);
}
