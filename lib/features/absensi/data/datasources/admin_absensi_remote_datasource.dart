import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/absensi_model.dart';

part 'admin_absensi_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class AdminAbsensiRemoteDataSource {
  @factoryMethod
  factory AdminAbsensiRemoteDataSource(@Named('dio') Dio dio) = _AdminAbsensiRemoteDataSource;

  // ========== ADMIN ABSENSI ENDPOINTS (NEW v2.0) ==========

  /// Get absensi by KRS ID
  @GET('/absensi/krs/{krsId}')
  Future<AbsensiResponse> getAbsensiByKrs(@Path('krsId') int krsId);

  /// Update absensi status
  @PUT('/absensi/{id}')
  Future<ApiResponse<dynamic>> updateAbsensi(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  /// Delete absensi record
  @DELETE('/absensi/{id}')
  Future<void> deleteAbsensi(@Path('id') int id);
}
