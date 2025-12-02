import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/models/pagination_meta.dart';

import '../../domain/entities/mahasiswa.dart';

part 'mahasiswa_model.freezed.dart';
part 'mahasiswa_model.g.dart';

@freezed
class MahasiswaModel with _$MahasiswaModel {
  const factory MahasiswaModel({
    @JsonKey(name: 'mahasiswa_id') required int mahasiswaId,
    @JsonKey(name: 'prodi_id') required int prodiId,
    @JsonKey(name: 'dosen_pa_id') int? dosenPaId,
    required String nim,
    @JsonKey(name: 'nama_mahasiswa') required String namaMahasiswa,
    required int angkatan,
    required String email,
    @JsonKey(name: 'no_telp') String? noTelp,
    String? alamat,
    @JsonKey(name: 'status_mahasiswa') required String statusMahasiswa,
    @JsonKey(name: 'ipk_kumulatif') double? ipkKumulatif,
    @JsonKey(name: 'total_sks_lulus') int? totalSksLulus,
    @JsonKey(name: 'nama_prodi') String? namaProdi,
    @JsonKey(name: 'nama_dosen_pa') String? namaDosenPa,
    @JsonKey(name: 'foto_url') String? fotoUrl,
  }) = _MahasiswaModel;

  const MahasiswaModel._();

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) =>
      _$MahasiswaModelFromJson(json);

  Mahasiswa toEntity() {
    return Mahasiswa(
      mahasiswaId: mahasiswaId,
      prodiId: prodiId,
      dosenPaId: dosenPaId,
      nim: nim,
      namaMahasiswa: namaMahasiswa,
      angkatan: angkatan,
      email: email,
      noTelp: noTelp ?? '',
      alamat: alamat ?? '',
      statusMahasiswa: statusMahasiswa,
      ipkKumulatif: ipkKumulatif,
      totalSksLulus: totalSksLulus,
      namaProdi: namaProdi,
      namaDosenPa: namaDosenPa,
    );
  }
}

@freezed
class MahasiswaResponse with _$MahasiswaResponse {
  const factory MahasiswaResponse({
    @Default([]) List<MahasiswaModel> data,
    required String message,
    PaginationMeta? pagination,
  }) = _MahasiswaResponse;

  factory MahasiswaResponse.fromJson(Map<String, dynamic> json) =>
      _$MahasiswaResponseFromJson(json);
}

@freezed
class SingleMahasiswaResponse with _$SingleMahasiswaResponse {
  const factory SingleMahasiswaResponse({
    required MahasiswaModel data,
    required String message,
  }) = _SingleMahasiswaResponse;

  factory SingleMahasiswaResponse.fromJson(Map<String, dynamic> json) =>
      _$SingleMahasiswaResponseFromJson(json);
}
