import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/tagihan_model.dart';

part 'tagihan_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class TagihanRemoteDataSource {
  @factoryMethod
  factory TagihanRemoteDataSource(@Named('dio') Dio dio) = _TagihanRemoteDataSource;

  @GET('/tagihan')
  Future<ApiResponse<List<TagihanModel>>> getAllTagihan();

  @GET('/tagihan/{id}')
  Future<ApiResponse<TagihanModel>> getTagihanById(@Path('id') int id);

  @GET('/tagihan/mahasiswa/{mahasiswaId}')
  Future<ApiResponse<List<TagihanModel>>> getTagihanByMahasiswa(@Path('mahasiswaId') int mahasiswaId);

  @POST('/tagihan')
  Future<ApiResponse<TagihanModel>> createTagihan(@Body() Map<String, dynamic> body);

  @PUT('/tagihan/{id}')
  Future<ApiResponse<TagihanModel>> updateTagihan(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE('/tagihan/{id}')
  Future<ApiResponse<dynamic>> deleteTagihan(@Path('id') int id);
}
