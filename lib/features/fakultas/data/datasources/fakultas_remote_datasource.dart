import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/fakultas_model.dart';
import '../models/fakultas_request.dart';

part 'fakultas_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class FakultasRemoteDataSource {
  @factoryMethod
  factory FakultasRemoteDataSource(@Named('dio') Dio dio) =
      _FakultasRemoteDataSource;

  @GET('/fakultas')
  @GET('/fakultas')
  Future<FakultasResponse> getAllFakultas();

  @GET('/fakultas/{id}')
  Future<FakultasModel> getFakultasById(@Path('id') int id);

  @POST('/fakultas')
  Future<FakultasModel> createFakultas(@Body() FakultasRequest request);

  @PUT('/fakultas/{id}')
  Future<FakultasModel> updateFakultas(
    @Path('id') int id,
    @Body() FakultasRequest request,
  );

  @DELETE('/fakultas/{id}')
  Future<void> deleteFakultas(@Path('id') int id);
}
