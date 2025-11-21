import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/pembayaran_model.dart';

part 'pembayaran_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class PembayaranRemoteDataSource {
  @factoryMethod
  factory PembayaranRemoteDataSource(@Named('dio') Dio dio) = _PembayaranRemoteDataSource;

  @GET('/pembayaran')
  Future<ApiResponse<List<PembayaranModel>>> getAllPembayaran();

  @GET('/pembayaran/{id}')
  Future<ApiResponse<PembayaranModel>> getPembayaranById(@Path('id') int id);

  @GET('/pembayaran/tagihan/{tagihanId}')
  Future<ApiResponse<List<PembayaranModel>>> getPembayaranByTagihan(@Path('tagihanId') int tagihanId);

  @GET('/pembayaran/mahasiswa/{mahasiswaId}')
  Future<ApiResponse<List<PembayaranModel>>> getPembayaranByMahasiswa(@Path('mahasiswaId') int mahasiswaId);

  @POST('/pembayaran')
  Future<ApiResponse<PembayaranModel>> createPembayaran(@Body() Map<String, dynamic> body);

  @DELETE('/pembayaran/{id}')
  Future<ApiResponse<dynamic>> deletePembayaran(@Path('id') int id);
}
