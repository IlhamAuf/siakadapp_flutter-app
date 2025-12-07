import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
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
}
