import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/jadwal_model.dart';

part 'jadwal_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class JadwalRemoteDataSource {
  @factoryMethod
  factory JadwalRemoteDataSource(@Named('dio') Dio dio) = _JadwalRemoteDataSource;

  @GET('/my/jadwal')
  Future<JadwalResponse> getMyJadwal();
}
