import 'package:freezed_annotation/freezed_annotation.dart';

part 'kurikulum_model.freezed.dart';
part 'kurikulum_model.g.dart';

@freezed
class KurikulumModel with _$KurikulumModel {
  const factory KurikulumModel({
    @JsonKey(name: 'kurikulum_id') required int kurikulumId,
    @JsonKey(name: 'prodi_id') required int prodiId,
    @JsonKey(name: 'kode_kurikulum') required String kodeKurikulum,
    @JsonKey(name: 'nama_kurikulum') required String namaKurikulum,
    @JsonKey(name: 'tahun_mulai') required int tahunMulai,
    @JsonKey(name: 'status_kurikulum') required bool statusKurikulum,
    @JsonKey(name: 'nama_prodi') String? namaProdi,
  }) = _KurikulumModel;

  factory KurikulumModel.fromJson(Map<String, dynamic> json) =>
      _$KurikulumModelFromJson(json);
}

@freezed
class KurikulumResponse with _$KurikulumResponse {
  const factory KurikulumResponse({
    required List<KurikulumModel> data,
    required String message,
  }) = _KurikulumResponse;

  factory KurikulumResponse.fromJson(Map<String, dynamic> json) =>
      _$KurikulumResponseFromJson(json);
}

@freezed
class SingleKurikulumResponse with _$SingleKurikulumResponse {
  const factory SingleKurikulumResponse({
    required KurikulumModel data,
    required String message,
  }) = _SingleKurikulumResponse;

  factory SingleKurikulumResponse.fromJson(Map<String, dynamic> json) =>
      _$SingleKurikulumResponseFromJson(json);
}
