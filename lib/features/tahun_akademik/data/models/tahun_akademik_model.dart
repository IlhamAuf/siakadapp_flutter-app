import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tahun_akademik.dart';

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

  const TahunAkademikModel._();

  factory TahunAkademikModel.fromJson(Map<String, dynamic> json) =>
      _$TahunAkademikModelFromJson(json);
}

extension TahunAkademikModelX on TahunAkademikModel {
  TahunAkademik toEntity() {
    return TahunAkademik(
      tahunAkademikId: tahunAkademikId,
      kodeTahun: kodeTahun,
      namaTahun: namaTahun,
      semester: semester,
      statusKrs: statusKrs,
      statusPenilaian: statusPenilaian,
    );
  }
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
