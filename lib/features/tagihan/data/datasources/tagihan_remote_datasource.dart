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

  @GET('/my/tagihan')
  Future<TagihanResponse> getTagihan();

  @GET('/my/pembayaran/history')
  Future<PembayaranHistoryResponse> getPembayaranHistory();

  // Admin Endpoints
  @GET('/tagihan')
  Future<TagihanResponse> getAllTagihan();

  @POST('/tagihan')
  Future<ApiResponse<TagihanModel>> createTagihan(@Body() Map<String, dynamic> body);

  @PUT('/tagihan/{id}')
  Future<ApiResponse<TagihanModel>> updateTagihan(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/tagihan/{id}')
  Future<void> deleteTagihan(@Path('id') int id);

  @GET('/pembayaran')
  Future<PembayaranHistoryResponse> getAllPembayaran();

  @POST('/pembayaran/{id}/verifikasi')
  Future<ApiResponse<dynamic>> verifyPembayaran(@Path('id') int id, @Body() Map<String, dynamic> body);
}
