import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/mata_kuliah_model.dart';
import '../models/mata_kuliah_request.dart';

part 'mata_kuliah_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class MataKuliahRemoteDataSource {
  @factoryMethod
  factory MataKuliahRemoteDataSource(@Named('dio') Dio dio) =
      _MataKuliahRemoteDataSource;

  @GET('/mata-kuliah')
  Future<MataKuliahResponse> getAllMataKuliah({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('q') String? query,
  });

  @GET('/mata-kuliah/{id}')
  Future<MataKuliahModel> getMataKuliahById(@Path('id') int id);

  @GET('/mata-kuliah/kurikulum/{kurikulum_id}')
  Future<MataKuliahResponse> getMataKuliahByKurikulum(
    @Path('kurikulum_id') int kurikulumId,
  );

  @POST('/mata-kuliah')
  Future<SingleMataKuliahResponse> createMataKuliah(@Body() MataKuliahRequest request);

  @PUT('/mata-kuliah/{id}')
  Future<SingleMataKuliahResponse> updateMataKuliah(
    @Path('id') int id,
    @Body() MataKuliahRequest request,
  );

  @DELETE('/mata-kuliah/{id}')
  Future<void> deleteMataKuliah(@Path('id') int id);
}
