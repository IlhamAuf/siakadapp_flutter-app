import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/berita_model.dart';

part 'berita_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class BeritaRemoteDataSource {
  @factoryMethod
  factory BeritaRemoteDataSource(@Named('dio') Dio dio) = _BeritaRemoteDataSource;

  @GET('/berita')
  Future<ApiResponse<List<BeritaModel>>> getAllBerita({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('q') String? query,
  });

  @POST('/berita')
  Future<ApiResponse<BeritaModel>> createBerita(@Body() Map<String, dynamic> body);

  @PUT('/berita/{id}')
  Future<ApiResponse<BeritaModel>> updateBerita(@Path('id') int id, @Body() Map<String, dynamic> body);
}
