import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/program_studi_model.dart';
import '../models/program_studi_request.dart';

part 'program_studi_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class ProgramStudiRemoteDataSource {
  @factoryMethod
  factory ProgramStudiRemoteDataSource(@Named('dio') Dio dio) =
      _ProgramStudiRemoteDataSource;

  @GET('/program-studi')
  Future<List<ProgramStudiModel>> getAllProgramStudi();

  @GET('/program-studi/{id}')
  Future<ProgramStudiModel> getProgramStudiById(@Path('id') int id);

  @GET('/program-studi/fakultas/{fakultas_id}')
  Future<List<ProgramStudiModel>> getProgramStudiByFakultas(
    @Path('fakultas_id') int fakultasId,
  );

  @POST('/program-studi')
  Future<ProgramStudiModel> createProgramStudi(
    @Body() ProgramStudiRequest request,
  );

  @PUT('/program-studi/{id}')
  Future<ProgramStudiModel> updateProgramStudi(
    @Path('id') int id,
    @Body() ProgramStudiRequest request,
  );

  @DELETE('/program-studi/{id}')
  Future<void> deleteProgramStudi(@Path('id') int id);
}
