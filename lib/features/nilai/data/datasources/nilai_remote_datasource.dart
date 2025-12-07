import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/nilai_model.dart';

part 'nilai_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class NilaiRemoteDataSource {
  @factoryMethod
  factory NilaiRemoteDataSource(@Named('dio') Dio dio) = _NilaiRemoteDataSource;

  @GET('/my/nilai')
  Future<NilaiResponse> getNilai(@Queries() Map<String, dynamic>? queries);

  @GET('/my/khs/{tahunAkademikId}')
  Future<KHSResponse> getKHS(@Path('tahunAkademikId') int tahunAkademikId);

  @GET('/my/transkrip')
  Future<TranskripResponse> getTranskrip();
}
