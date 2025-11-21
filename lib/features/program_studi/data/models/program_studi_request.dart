import 'package:freezed_annotation/freezed_annotation.dart';

part 'program_studi_request.freezed.dart';
part 'program_studi_request.g.dart';

@freezed
class ProgramStudiRequest with _$ProgramStudiRequest {
  const factory ProgramStudiRequest({
    @JsonKey(name: 'fakultas_id') required int fakultasId,
    @JsonKey(name: 'kode_prodi') required String kodeProdi,
    @JsonKey(name: 'nama_prodi') required String namaProdi,
    required String jenjang,
  }) = _ProgramStudiRequest;

  factory ProgramStudiRequest.fromJson(Map<String, dynamic> json) =>
      _$ProgramStudiRequestFromJson(json);
}
