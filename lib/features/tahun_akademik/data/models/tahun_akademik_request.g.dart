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
      statusKrs: json['status_krs'] as String,
      statusPenilaian: json['status_penilaian'] as String,
    );

Map<String, dynamic> _$$TahunAkademikRequestImplToJson(
        _$TahunAkademikRequestImpl instance) =>
    <String, dynamic>{
      'kode_tahun': instance.kodeTahun,
      'nama_tahun': instance.namaTahun,
      'semester': instance.semester,
      'status_krs': instance.statusKrs,
      'status_penilaian': instance.statusPenilaian,
    };
