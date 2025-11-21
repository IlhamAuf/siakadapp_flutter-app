import 'package:freezed_annotation/freezed_annotation.dart';

part 'fakultas_model.freezed.dart';
part 'fakultas_model.g.dart';

@freezed
class FakultasModel with _$FakultasModel {
  const factory FakultasModel({
    @JsonKey(name: 'fakultas_id') required int fakultasId,
    @JsonKey(name: 'kode_fakultas') required String kodeFakultas,
    @JsonKey(name: 'nama_fakultas') required String namaFakultas,
  }) = _FakultasModel;

  factory FakultasModel.fromJson(Map<String, dynamic> json) =>
      _$FakultasModelFromJson(json);
}

@freezed
class FakultasResponse with _$FakultasResponse {
  const factory FakultasResponse({
    required List<FakultasModel> data,
    required String message,
  }) = _FakultasResponse;

  factory FakultasResponse.fromJson(Map<String, dynamic> json) =>
      _$FakultasResponseFromJson(json);
}
