import 'dart:io';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'api_response.dart';
import 'models/upload_response.dart';

part 'upload_datasource.g.dart';

@RestApi()
abstract class UploadDataSource {
  @factoryMethod
  factory UploadDataSource(@Named('dio') Dio dio) = _UploadDataSource;

  @POST('/upload/profile')
  @MultiPart()
  Future<ApiResponse<UploadResponse>> uploadProfile(
    @Part(name: 'image') File image,
  );

  @POST('/upload/absensi')
  @MultiPart()
  Future<ApiResponse<UploadResponse>> uploadAbsensi(
    @Part(name: 'image') File image,
    @Part(name: 'kelas_id') int kelasId,
  );
}
