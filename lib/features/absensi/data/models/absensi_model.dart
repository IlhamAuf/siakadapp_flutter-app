import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/absensi.dart';

part 'absensi_model.freezed.dart';
part 'absensi_model.g.dart';

@freezed
class AbsensiModel with _$AbsensiModel {
  const factory AbsensiModel({
    @JsonKey(name: 'absensi_id') int? absensiId,
    @JsonKey(name: 'krs_id') required int krsId,
    @JsonKey(name: 'pertemuan_ke') required int pertemuanKe,
    @Default('-') String tanggal,
    @JsonKey(name: 'status_kehadiran') @Default('-') String statusKehadiran,
    double? latitude,
    double? longitude,
    @JsonKey(name: 'akurasi_lokasi') double? akurasiLokasi,
    @JsonKey(name: 'foto_url') String? fotoUrl,
  }) = _AbsensiModel;

  factory AbsensiModel.fromJson(Map<String, dynamic> json) =>
      _$AbsensiModelFromJson(json);
}

extension AbsensiModelX on AbsensiModel {
  Absensi toEntity() => Absensi(
        absensiId: absensiId,
        // Note: Model has krsId from API response, but entity expects pertemuanId
        // For GET responses (history), we don't have pertemuanId, so use krsId as placeholder
        // This is a limitation - ideally backend should return pertemuan_id too
        pertemuanId: krsId, // TODO: Backend should return pertemuan_id
        pertemuanKe: pertemuanKe,
        tanggal: tanggal,
        statusKehadiran: statusKehadiran,
        latitude: latitude,
        longitude: longitude,
        akurasiLokasi: akurasiLokasi,
        fotoUrl: fotoUrl,
      );
}

@freezed
class AbsensiStatsModel with _$AbsensiStatsModel {
  const factory AbsensiStatsModel({
    @JsonKey(name: 'total_pertemuan') @Default(0) int totalAbsensi,
    @JsonKey(name: 'total_hadir') @Default(0) int totalHadir,
    @JsonKey(name: 'total_izin') @Default(0) int totalIzin,
    @JsonKey(name: 'total_sakit') @Default(0) int totalSakit,
    @JsonKey(name: 'total_alpha') @Default(0) int totalAlpha,
    @JsonKey(name: 'persentase_hadir') @Default(0.0) double persentaseKehadiran,
  }) = _AbsensiStatsModel;

  factory AbsensiStatsModel.fromJson(Map<String, dynamic> json) =>
      _$AbsensiStatsModelFromJson(json);
}

@freezed
class AbsensiResponse with _$AbsensiResponse {
  const factory AbsensiResponse({
    @Default('') String message,
    @Default([]) List<AbsensiModel> data,
  }) = _AbsensiResponse;

  factory AbsensiResponse.fromJson(Map<String, dynamic> json) =>
      _$AbsensiResponseFromJson(json);
}

@freezed
class AbsensiStatsResponse with _$AbsensiStatsResponse {
  const factory AbsensiStatsResponse({
    @Default('') String message,
    @Default(AbsensiStatsModel()) AbsensiStatsModel data,
  }) = _AbsensiStatsResponse;

  factory AbsensiStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$AbsensiStatsResponseFromJson(json);
}
