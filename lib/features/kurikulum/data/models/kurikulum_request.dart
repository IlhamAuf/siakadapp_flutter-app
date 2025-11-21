import 'package:freezed_annotation/freezed_annotation.dart';

part 'kurikulum_request.freezed.dart';
part 'kurikulum_request.g.dart';

@freezed
class KurikulumRequest with _$KurikulumRequest {
  const factory KurikulumRequest({
    @JsonKey(name: 'prodi_id') required int prodiId,
    @JsonKey(name: 'kode_kurikulum') required String kodeKurikulum,
    @JsonKey(name: 'nama_kurikulum') required String namaKurikulum,
    @JsonKey(name: 'tahun_mulai') required int tahunMulai,
    @JsonKey(name: 'status_kurikulum') required bool statusKurikulum,
  }) = _KurikulumRequest;

  factory KurikulumRequest.fromJson(Map<String, dynamic> json) =>
      _$KurikulumRequestFromJson(json);
}
