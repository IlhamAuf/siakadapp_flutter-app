import 'package:freezed_annotation/freezed_annotation.dart';

part 'jadwal_model.freezed.dart';
part 'jadwal_model.g.dart';

@freezed
class JadwalModel with _$JadwalModel {
  const factory JadwalModel({
    @JsonKey(name: 'jadwal_id') required int jadwalId,
    @JsonKey(name: 'krs_id') int? krsId,
    @JsonKey(name: 'kelas_id') required int kelasId,
    @JsonKey(name: 'nama_kelas') required String namaKelas,
    @JsonKey(name: 'mata_kuliah') required String mataKuliah,
    @JsonKey(name: 'kode_mk') required String kodeMk,
    required int sks,
    required String dosen,
    required String hari,
    @JsonKey(name: 'jam_mulai') required String jamMulai,
    @JsonKey(name: 'jam_selesai') required String jamSelesai,
    @JsonKey(name: 'ruangan_id') int? ruanganId,
    required String ruangan,
    @JsonKey(name: 'tahun_akademik') required String tahunAkademik,
    @JsonKey(name: 'pertemuan_ke') int? pertemuanKe,
  }) = _JadwalModel;

  factory JadwalModel.fromJson(Map<String, dynamic> json) =>
      _$JadwalModelFromJson(json);
}

@freezed
class JadwalResponse with _$JadwalResponse {
  const factory JadwalResponse({
    required String message,
    required List<JadwalModel> data,
  }) = _JadwalResponse;

  factory JadwalResponse.fromJson(Map<String, dynamic> json) =>
      _$JadwalResponseFromJson(json);
}
