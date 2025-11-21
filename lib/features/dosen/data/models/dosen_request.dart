import 'package:freezed_annotation/freezed_annotation.dart';

part 'dosen_request.freezed.dart';
part 'dosen_request.g.dart';

@freezed
class DosenRequest with _$DosenRequest {
  const factory DosenRequest({
    @JsonKey(name: 'prodi_id') required int prodiId,
    required String nidn,
    @JsonKey(name: 'nama_dosen') required String namaDosen,
    required String email,
    @JsonKey(name: 'no_telp') required String noTelp,
  }) = _DosenRequest;

  factory DosenRequest.fromJson(Map<String, dynamic> json) =>
      _$DosenRequestFromJson(json);
}
