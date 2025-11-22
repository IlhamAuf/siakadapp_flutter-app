import 'package:freezed_annotation/freezed_annotation.dart';

part 'mata_kuliah_model.freezed.dart';
part 'mata_kuliah_model.g.dart';

@freezed
class MataKuliahModel with _$MataKuliahModel {
  const factory MataKuliahModel({
    @JsonKey(name: 'matakuliah_id') required int matakuliahId,
    @JsonKey(name: 'kurikulum_id') required int kurikulumId,
    @JsonKey(name: 'kode_mk') required String kodeMk,
    @JsonKey(name: 'nama_mk') required String namaMk,
    required int sks,
    @JsonKey(name: 'semester_wajib') required int semesterWajib,
    @JsonKey(name: 'tipe_mk') required String tipeMk,
    String? deskripsi,
    @JsonKey(name: 'nama_kurikulum') String? namaKurikulum,
  }) = _MataKuliahModel;

  factory MataKuliahModel.fromJson(Map<String, dynamic> json) =>
      _$MataKuliahModelFromJson(json);
}

@freezed
class MataKuliahResponse with _$MataKuliahResponse {
  const factory MataKuliahResponse({
    required List<MataKuliahModel> data,
    required String message,
  }) = _MataKuliahResponse;

  factory MataKuliahResponse.fromJson(Map<String, dynamic> json) =>
      _$MataKuliahResponseFromJson(json);
}

@freezed
class SingleMataKuliahResponse with _$SingleMataKuliahResponse {
  const factory SingleMataKuliahResponse({
    required MataKuliahModel data,
    required String message,
  }) = _SingleMataKuliahResponse;

  factory SingleMataKuliahResponse.fromJson(Map<String, dynamic> json) =>
      _$SingleMataKuliahResponseFromJson(json);
}
