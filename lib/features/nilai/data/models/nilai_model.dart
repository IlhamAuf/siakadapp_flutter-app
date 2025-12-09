import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/nilai.dart';

part 'nilai_model.freezed.dart';
part 'nilai_model.g.dart';

@freezed
class NilaiModel with _$NilaiModel {
  const NilaiModel._();
  
  const factory NilaiModel({
    @JsonKey(name: 'nilai_id') @Default(0) int nilaiId,
    @JsonKey(name: 'krs_id') required int krsId,
    @JsonKey(name: 'kode_mk') required String kodeMk,
    @JsonKey(name: 'nama_mk') required String namaMk,
    required int sks,
    @JsonKey(name: 'nilai_angka') double? nilaiAngka,
    @JsonKey(name: 'nilai_huruf') String? nilaiHuruf,
    @JsonKey(name: 'nilai_bobot') double? nilaiBobot,
    @JsonKey(name: 'nilai_akhir') double? nilaiAkhir,
    @JsonKey(name: 'nilai_indeks') double? nilaiIndeks,
    String? keterangan,
    @JsonKey(name: 'tahun_akademik') Map<String, dynamic>? tahunAkademik,
    @JsonKey(name: 'semester') String? semester,
  }) = _NilaiModel;

  factory NilaiModel.fromJson(Map<String, dynamic> json) =>
      _$NilaiModelFromJson(json);
      
  Nilai toEntity() => Nilai(
        nilaiId: nilaiId,
        krsId: krsId,
        kodeMk: kodeMk,
        namaMk: namaMk,
        sks: sks,
        nilaiAngka: nilaiAngka ?? nilaiAkhir,
        nilaiHuruf: nilaiHuruf,
        nilaiBobot: nilaiBobot ?? nilaiIndeks,
        keterangan: keterangan,
        tahunAkademik: tahunAkademik,
        semester: semester,
      );
}

@freezed
class KHSModel with _$KHSModel {
  const KHSModel._();
  
  const factory KHSModel({
    @JsonKey(name: 'tahun_akademik') required String tahunAkademik,
    required String semester,
    @JsonKey(name: 'ip_semester') required double ipSemester,
    @JsonKey(name: 'total_sks') required int totalSks,
    @JsonKey(name: 'nilai_list') required List<NilaiModel> nilaiList,
  }) = _KHSModel;

  factory KHSModel.fromJson(Map<String, dynamic> json) =>
      _$KHSModelFromJson(json);
      
  KHS toEntity() => KHS(
        tahunAkademik: tahunAkademik,
        semester: semester,
        ipSemester: ipSemester,
        totalSks: totalSks,
        nilaiList: nilaiList.map((n) => n.toEntity()).toList(),
      );
}

@freezed
class SemesterDataModel with _$SemesterDataModel {
  const SemesterDataModel._();
  
  const factory SemesterDataModel({
    @JsonKey(name: 'tahun') required String tahunAkademik,
    required String semester,
    @JsonKey(name: 'ips') required double ipSemester,
    @JsonKey(name: 'total_sks') required int sks,
    @JsonKey(name: 'daftar_nilai') required List<NilaiModel> nilaiList,
  }) = _SemesterDataModel;

  factory SemesterDataModel.fromJson(Map<String, dynamic> json) =>
      _$SemesterDataModelFromJson(json);
      
  SemesterData toEntity() => SemesterData(
        tahunAkademik: tahunAkademik,
        semester: semester,
        ipSemester: ipSemester,
        sks: sks,
        nilaiList: nilaiList.map((n) => n.toEntity()).toList(),
      );
}

@freezed
class TranskripModel with _$TranskripModel {
  const TranskripModel._();
  
  const factory TranskripModel({
    @JsonKey(name: 'ipk_kumulatif') required double ipk,
    @JsonKey(name: 'total_sks_lulus') required int totalSksLulus,
    @JsonKey(name: 'nilai_per_semester') required List<SemesterDataModel> semesterList,
  }) = _TranskripModel;

  factory TranskripModel.fromJson(Map<String, dynamic> json) =>
      _$TranskripModelFromJson(json);
      
  Transkrip toEntity() => Transkrip(
        ipk: ipk,
        totalSksLulus: totalSksLulus,
        semesterList: semesterList.map((s) => s.toEntity()).toList(),
      );
}

// Response wrappers
@freezed
class NilaiResponse with _$NilaiResponse {
  const factory NilaiResponse({
    List<NilaiModel>? data,
    required String message,
  }) = _NilaiResponse;

  factory NilaiResponse.fromJson(Map<String, dynamic> json) =>
      _$NilaiResponseFromJson(json);
}

@freezed
class KHSResponse with _$KHSResponse {
  const factory KHSResponse({
    required KHSModel data,
    required String message,
  }) = _KHSResponse;

  factory KHSResponse.fromJson(Map<String, dynamic> json) =>
      _$KHSResponseFromJson(json);
}

@freezed
class TranskripResponse with _$TranskripResponse {
  const factory TranskripResponse({
    required TranskripModel data,
    required String message,
  }) = _TranskripResponse;

  factory TranskripResponse.fromJson(Map<String, dynamic> json) =>
      _$TranskripResponseFromJson(json);
}

// ========== DOSEN NILAI MODELS (NEW v2.0) ==========

/// Model untuk nilai per kelas (dosen view)
@freezed
class NilaiKelasModel with _$NilaiKelasModel {
  const NilaiKelasModel._();
  
  const factory NilaiKelasModel({
    @JsonKey(name: 'krs_id') required int krsId,
    @JsonKey(name: 'mahasiswa_id') required int mahasiswaId,
    @JsonKey(name: 'nama_mahasiswa') required String namaMahasiswa,
    required String nim,
    @JsonKey(name: 'kode_mk') String? kodeMk,
    @JsonKey(name: 'nama_mk') String? namaMk,
    int? sks,
    @JsonKey(name: 'nilai_tugas') double? nilaiTugas,
    @JsonKey(name: 'nilai_uts') double? nilaiUts,
    @JsonKey(name: 'nilai_uas') double? nilaiUas,
    @JsonKey(name: 'nilai_akhir') double? nilaiAkhir,
    @JsonKey(name: 'nilai_huruf') String? nilaiHuruf,
    @JsonKey(name: 'sudah_diproses') @Default(false) bool sudahDiproses,
  }) = _NilaiKelasModel;

  factory NilaiKelasModel.fromJson(Map<String, dynamic> json) =>
      _$NilaiKelasModelFromJson(json);
}

/// Response untuk list nilai per kelas
@freezed
class NilaiKelasResponse with _$NilaiKelasResponse {
  const factory NilaiKelasResponse({
    required List<NilaiKelasModel> data,
    required String message,
  }) = _NilaiKelasResponse;

  factory NilaiKelasResponse.fromJson(Map<String, dynamic> json) =>
      _$NilaiKelasResponseFromJson(json);
}

/// Response untuk bulk input nilai
@freezed
class NilaiBulkResponse with _$NilaiBulkResponse {
  const factory NilaiBulkResponse({
    required Map<String, dynamic> data,  // Backend returns {success_count, failed_count}
    required String message,
  }) = _NilaiBulkResponse;

  factory NilaiBulkResponse.fromJson(Map<String, dynamic> json) =>
      _$NilaiBulkResponseFromJson(json);
}

