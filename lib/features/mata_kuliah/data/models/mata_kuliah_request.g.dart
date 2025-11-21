// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mata_kuliah_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MataKuliahRequestImpl _$$MataKuliahRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$MataKuliahRequestImpl(
      kurikulumId: (json['kurikulum_id'] as num).toInt(),
      kodeMk: json['kode_mk'] as String,
      namaMk: json['nama_mk'] as String,
      sks: (json['sks'] as num).toInt(),
      semesterWajib: (json['semester_wajib'] as num).toInt(),
      tipeMk: json['tipe_mk'] as String,
      deskripsi: json['deskripsi'] as String?,
    );

Map<String, dynamic> _$$MataKuliahRequestImplToJson(
        _$MataKuliahRequestImpl instance) =>
    <String, dynamic>{
      'kurikulum_id': instance.kurikulumId,
      'kode_mk': instance.kodeMk,
      'nama_mk': instance.namaMk,
      'sks': instance.sks,
      'semester_wajib': instance.semesterWajib,
      'tipe_mk': instance.tipeMk,
      'deskripsi': instance.deskripsi,
    };
