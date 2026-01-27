import 'package:freezed_annotation/freezed_annotation.dart';

part 'dosen_absensi_model.freezed.dart';
part 'dosen_absensi_model.g.dart';

/// Model untuk data absensi yang dilihat dosen per pertemuan
@freezed
class DosenAbsensiModel with _$DosenAbsensiModel {
  const factory DosenAbsensiModel({
    @JsonKey(name: 'absensi_id') required int absensiId,
    @JsonKey(name: 'krs_id') int? krsId,
    @JsonKey(name: 'pertemuan_ke') @Default(0) int pertemuanKe,
    @Default('') String tanggal,
    @JsonKey(name: 'status_kehadiran') @Default('Hadir') String statusKehadiran,
    @JsonKey(name: 'waktu_absen') String? waktuAbsen,
    double? latitude,
    double? longitude,
    @JsonKey(name: 'akurasi_lokasi') double? akurasiLokasi,
    @JsonKey(name: 'foto_url') String? fotoUrl,
    @JsonKey(name: 'is_validated') @Default(false) bool isValidated,
    @JsonKey(name: 'validation_status') String? validationStatus,
    @JsonKey(name: 'validated_by_nama') String? validatedByNama,
    @JsonKey(name: 'mahasiswa_id') int? mahasiswaId,
    @JsonKey(name: 'mahasiswa_nim') String? mahasiswaNim,
    @JsonKey(name: 'mahasiswa_nama') @Default('Mahasiswa') String mahasiswaNama,
    @JsonKey(name: 'mata_kuliah_nama') String? mataKuliahNama,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _DosenAbsensiModel;

  factory DosenAbsensiModel.fromJson(Map<String, dynamic> json) =>
      _$DosenAbsensiModelFromJson(json);
}



/// Response wrapper untuk list absensi
@freezed
class DosenAbsensiListResponse with _$DosenAbsensiListResponse {
  const factory DosenAbsensiListResponse({
    @Default('') String status,
    @Default([]) List<DosenAbsensiModel> data,
  }) = _DosenAbsensiListResponse;

  factory DosenAbsensiListResponse.fromJson(Map<String, dynamic> json) =>
      _$DosenAbsensiListResponseFromJson(json);
}

/// Response untuk bulk validate
@freezed
class BulkValidateResponse with _$BulkValidateResponse {
  const factory BulkValidateResponse({
    @Default('') String status,
    @Default('') String message,
    @JsonKey(name: 'total_processed') @Default(0) int totalProcessed,
    @JsonKey(name: 'total_valid') @Default(0) int totalValid,
    @JsonKey(name: 'total_invalid') @Default(0) int totalInvalid,
  }) = _BulkValidateResponse;

  factory BulkValidateResponse.fromJson(Map<String, dynamic> json) =>
      _$BulkValidateResponseFromJson(json);
}
