import 'package:freezed_annotation/freezed_annotation.dart';

part 'tahun_akademik_model.freezed.dart';
part 'tahun_akademik_model.g.dart';

@freezed
class TahunAkademikModel with _$TahunAkademikModel {
  const factory TahunAkademikModel({
    @JsonKey(name: 'tahun_akademik_id') required int tahunAkademikId,
    @JsonKey(name: 'kode_tahun') required String kodeTahun,
    @JsonKey(name: 'nama_tahun') required String namaTahun,
    required String semester,
    @JsonKey(name: 'status_krs') required String statusKrs,
    @JsonKey(name: 'status_penilaian') required String statusPenilaian,
  }) = _TahunAkademikModel;

  factory TahunAkademikModel.fromJson(Map<String, dynamic> json) =>
      _$TahunAkademikModelFromJson(json);
}

@freezed
class TahunAkademikResponse with _$TahunAkademikResponse {
  const factory TahunAkademikResponse({
    required List<TahunAkademikModel> data,
    required String message,
  }) = _TahunAkademikResponse;

  factory TahunAkademikResponse.fromJson(Map<String, dynamic> json) =>
      _$TahunAkademikResponseFromJson(json);
}
