import 'package:freezed_annotation/freezed_annotation.dart';

part 'mata_kuliah_request.freezed.dart';
part 'mata_kuliah_request.g.dart';

@freezed
class MataKuliahRequest with _$MataKuliahRequest {
  const factory MataKuliahRequest({
    @JsonKey(name: 'kurikulum_id') required int kurikulumId,
    @JsonKey(name: 'kode_mk') required String kodeMk,
    @JsonKey(name: 'nama_mk') required String namaMk,
    required int sks,
    @JsonKey(name: 'semester_wajib') required int semesterWajib,
    @JsonKey(name: 'tipe_mk') required String tipeMk,
    String? deskripsi,
  }) = _MataKuliahRequest;

  factory MataKuliahRequest.fromJson(Map<String, dynamic> json) =>
      _$MataKuliahRequestFromJson(json);
}
