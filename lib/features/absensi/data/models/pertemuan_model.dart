import 'package:freezed_annotation/freezed_annotation.dart';

part 'pertemuan_model.freezed.dart';
part 'pertemuan_model.g.dart';

@freezed
class PertemuanModel with _$PertemuanModel {
  const factory PertemuanModel({
    @JsonKey(name: 'pertemuan_id') required int pertemuanId,
    @JsonKey(name: 'pertemuan_ke') required int pertemuanKe,
    @JsonKey(name: 'kelas_id') required int kelasId,
    @JsonKey(name: 'nama_kelas') required String namaKelas,
    @JsonKey(name: 'mata_kuliah') required String mataKuliah,
    @JsonKey(name: 'kode_mk') required String kodeMk,
    required String status,
    @JsonKey(name: 'waktu_mulai') required String waktuMulai,
    @JsonKey(name: 'window_selesai') required String windowSelesai,
    @JsonKey(name: 'time_remaining_minutes') required int timeRemainingMinutes,
    @JsonKey(name: 'can_attend') required bool canAttend,
    @JsonKey(name: 'already_attended') required bool alreadyAttended,
    @JsonKey(name: 'topik_materi') String? topikMateri,
  }) = _PertemuanModel;

  factory PertemuanModel.fromJson(Map<String, dynamic> json) =>
      _$PertemuanModelFromJson(json);
}

@freezed
class PertemuanListResponse with _$PertemuanListResponse {
  const factory PertemuanListResponse({
    @Default('') String message,
    @Default([]) List<PertemuanModel> data,
  }) = _PertemuanListResponse;

  factory PertemuanListResponse.fromJson(Map<String, dynamic> json) =>
      _$PertemuanListResponseFromJson(json);
}
