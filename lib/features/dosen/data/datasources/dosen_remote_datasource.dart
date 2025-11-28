import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/dosen_model.dart';
import '../models/dosen_request.dart';

part 'dosen_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class DosenRemoteDataSource {
  @factoryMethod
  factory DosenRemoteDataSource(@Named('dio') Dio dio) =
      _DosenRemoteDataSource;

  @GET('/dosen')
  Future<DosenResponse> getAllDosen(@Query('q') String? query);

  @GET('/dosen/{id}')
  Future<DosenModel> getDosenById(@Path('id') int id);

  @GET('/dosen/prodi/{prodi_id}')
  Future<DosenResponse> getDosenByProdi(@Path('prodi_id') int prodiId);

  @POST('/dosen')
  Future<SingleDosenResponse> createDosen(@Body() DosenRequest request);

  @PUT('/dosen/{id}')
  Future<SingleDosenResponse> updateDosen(
    @Path('id') int id,
    @Body() DosenRequest request,
  );

  @DELETE('/dosen/{id}')
  Future<void> deleteDosen(@Path('id') int id);
}
