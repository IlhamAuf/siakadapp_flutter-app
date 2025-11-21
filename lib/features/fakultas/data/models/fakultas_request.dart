import 'package:freezed_annotation/freezed_annotation.dart';

part 'fakultas_request.freezed.dart';
part 'fakultas_request.g.dart';

@freezed
class FakultasRequest with _$FakultasRequest {
  const factory FakultasRequest({
    @JsonKey(name: 'kode_fakultas') required String kodeFakultas,
    @JsonKey(name: 'nama_fakultas') required String namaFakultas,
  }) = _FakultasRequest;

  factory FakultasRequest.fromJson(Map<String, dynamic> json) =>
      _$FakultasRequestFromJson(json);
}
