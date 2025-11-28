import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/absensi.dart';

part 'absensi_model.freezed.dart';
part 'absensi_model.g.dart';

@freezed
class AbsensiModel with _$AbsensiModel {
  const factory AbsensiModel({
    @JsonKey(name: 'krs_id') required int krsId,
    @JsonKey(name: 'pertemuan_ke') required int pertemuanKe,
    required double latitude,
    required double longitude,
    @JsonKey(name: 'foto_url') required String fotoUrl,
  }) = _AbsensiModel;

  factory AbsensiModel.fromJson(Map<String, dynamic> json) =>
      _$AbsensiModelFromJson(json);
}

extension AbsensiModelX on AbsensiModel {
  Absensi toEntity() => Absensi(
        krsId: krsId,
        pertemuanKe: pertemuanKe,
        latitude: latitude,
        longitude: longitude,
        fotoUrl: fotoUrl,
      );
}
