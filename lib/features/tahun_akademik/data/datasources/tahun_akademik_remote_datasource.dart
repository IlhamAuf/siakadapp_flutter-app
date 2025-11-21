import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/tahun_akademik_model.dart';
import '../models/tahun_akademik_request.dart';

part 'tahun_akademik_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class TahunAkademikRemoteDataSource {
  @factoryMethod
  factory TahunAkademikRemoteDataSource(@Named('dio') Dio dio) =
      _TahunAkademikRemoteDataSource;

  @GET('/tahun-akademik')
  Future<List<TahunAkademikModel>> getAllTahunAkademik();

  @GET('/tahun-akademik/{id}')
  Future<TahunAkademikModel> getTahunAkademikById(@Path('id') int id);

  @GET('/tahun-akademik/active')
  Future<TahunAkademikModel> getActiveTahunAkademik();

  @POST('/tahun-akademik')
  Future<TahunAkademikModel> createTahunAkademik(
    @Body() TahunAkademikRequest request,
  );

  @PUT('/tahun-akademik/{id}')
  Future<TahunAkademikModel> updateTahunAkademik(
    @Path('id') int id,
    @Body() TahunAkademikRequest request,
  );

  @DELETE('/tahun-akademik/{id}')
  Future<void> deleteTahunAkademik(@Path('id') int id);
}
