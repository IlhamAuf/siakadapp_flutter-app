import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/kurikulum_model.dart';
import '../models/kurikulum_request.dart';

part 'kurikulum_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class KurikulumRemoteDataSource {
  @factoryMethod
  factory KurikulumRemoteDataSource(@Named('dio') Dio dio) =
      _KurikulumRemoteDataSource;

  @GET('/kurikulum')
  Future<KurikulumResponse> getAllKurikulum();

  @GET('/kurikulum/{id}')
  Future<KurikulumModel> getKurikulumById(@Path('id') int id);

  @GET('/kurikulum/prodi/{prodi_id}')
  Future<KurikulumResponse> getKurikulumByProdi(
    @Path('prodi_id') int prodiId,
  );

  @POST('/kurikulum')
  Future<SingleKurikulumResponse> createKurikulum(@Body() KurikulumRequest request);

  @PUT('/kurikulum/{id}')
  Future<SingleKurikulumResponse> updateKurikulum(
    @Path('id') int id,
    @Body() KurikulumRequest request,
  );

  @DELETE('/kurikulum/{id}')
  Future<void> deleteKurikulum(@Path('id') int id);
}
