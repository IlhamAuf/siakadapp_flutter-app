import 'package:freezed_annotation/freezed_annotation.dart';

part 'tahun_akademik_request.freezed.dart';
part 'tahun_akademik_request.g.dart';

@freezed
class TahunAkademikRequest with _$TahunAkademikRequest {
  const factory TahunAkademikRequest({
    @JsonKey(name: 'kode_tahun') required String kodeTahun,
    @JsonKey(name: 'nama_tahun') required String namaTahun,
    required String semester,
    @JsonKey(name: 'is_krs_open') required bool isKrsOpen,
    @JsonKey(name: 'is_penilaian_open') required bool isPenilaianOpen,
  }) = _TahunAkademikRequest;

  factory TahunAkademikRequest.fromJson(Map<String, dynamic> json) =>
      _$TahunAkademikRequestFromJson(json);
}
