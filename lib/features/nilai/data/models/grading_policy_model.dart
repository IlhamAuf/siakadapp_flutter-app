import 'package:freezed_annotation/freezed_annotation.dart';

part 'grading_policy_model.freezed.dart';
part 'grading_policy_model.g.dart';

@freezed
class GradingPolicyModel with _$GradingPolicyModel {
  const factory GradingPolicyModel({
    @JsonKey(name: 'kelas_id') required int kelasId,
    @JsonKey(name: 'komponen_nilai') required KomponenNilai komponenNilai,
    @JsonKey(name: 'aturan_presensi') required AturanPresensi aturanPresensi,
  }) = _GradingPolicyModel;

  factory GradingPolicyModel.fromJson(Map<String, dynamic> json) =>
      _$GradingPolicyModelFromJson(json);
}

@freezed
class KomponenNilai with _$KomponenNilai {
  const factory KomponenNilai({
    required double tugas,
    required double uts,
    required double uas,
    required double presensi,
  }) = _KomponenNilai;

  factory KomponenNilai.fromJson(Map<String, dynamic> json) =>
      _$KomponenNilaiFromJson(json);
}

@freezed
class AturanPresensi with _$AturanPresensi {
  const factory AturanPresensi({
    @JsonKey(name: 'sakit_val') required int sakitVal,
    @JsonKey(name: 'izin_val') required int izinVal,
    @JsonKey(name: 'alpha_val') required int alphaVal,
    @JsonKey(name: 'min_kehadiran') int? minKehadiran,
  }) = _AturanPresensi;

  factory AturanPresensi.fromJson(Map<String, dynamic> json) =>
      _$AturanPresensiFromJson(json);
}
