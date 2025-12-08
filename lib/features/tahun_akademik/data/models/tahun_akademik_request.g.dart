// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tahun_akademik_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TahunAkademikRequestImpl _$$TahunAkademikRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$TahunAkademikRequestImpl(
      kodeTahun: json['kode_tahun'] as String,
      namaTahun: json['nama_tahun'] as String,
      semester: json['semester'] as String,
      isKrsOpen: json['is_krs_open'] as bool,
      isPenilaianOpen: json['is_penilaian_open'] as bool,
    );

Map<String, dynamic> _$$TahunAkademikRequestImplToJson(
        _$TahunAkademikRequestImpl instance) =>
    <String, dynamic>{
      'kode_tahun': instance.kodeTahun,
      'nama_tahun': instance.namaTahun,
      'semester': instance.semester,
      'is_krs_open': instance.isKrsOpen,
      'is_penilaian_open': instance.isPenilaianOpen,
    };
