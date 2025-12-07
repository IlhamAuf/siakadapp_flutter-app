import 'dart:io';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_response.dart';
import '../models/absensi_model.dart';

import '../models/next_meeting_model.dart';

part 'absensi_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class AbsensiRemoteDataSource {
  @factoryMethod
  factory AbsensiRemoteDataSource(@Named('dio') Dio dio) = _AbsensiRemoteDataSource;

  @POST('/my/absensi')
  @MultiPart()
  Future<void> absenMasuk({
    @Part(name: 'krs_id') required int krsId,
    @Part(name: 'pertemuan_ke') required int pertemuanKe,
    @Part(name: 'latitude') required double latitude,
    @Part(name: 'longitude') required double longitude,
    @Part(name: 'status') required String status,
    @Part(name: 'foto') required File foto,
  });

  @GET('/my/absensi/next')
  Future<ApiResponse<NextMeetingModel>> getNextMeeting(
    @Query('krs_id') int krsId,
  );

  @GET('/my/absensi/krs/{krsId}')
  Future<AbsensiResponse> getAbsensiByKrs(@Path('krsId') int krsId);

  @GET('/my/absensi/stats')
  Future<AbsensiStatsResponse> getAbsensiStats(@Query('tahun_akademik_id') int? tahunAkademikId);
}
