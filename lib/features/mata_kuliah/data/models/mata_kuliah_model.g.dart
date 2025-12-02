// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mata_kuliah_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MataKuliahModelImpl _$$MataKuliahModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MataKuliahModelImpl(
      matakuliahId: (json['matakuliah_id'] as num).toInt(),
      kurikulumId: (json['kurikulum_id'] as num).toInt(),
      kodeMk: json['kode_mk'] as String,
      namaMk: json['nama_mk'] as String,
      sks: (json['sks'] as num).toInt(),
      semesterWajib: (json['semester_wajib'] as num).toInt(),
      tipeMk: json['tipe_mk'] as String?,
      deskripsi: json['deskripsi'] as String?,
      namaKurikulum: json['nama_kurikulum'] as String?,
    );

Map<String, dynamic> _$$MataKuliahModelImplToJson(
        _$MataKuliahModelImpl instance) =>
    <String, dynamic>{
      'matakuliah_id': instance.matakuliahId,
      'kurikulum_id': instance.kurikulumId,
      'kode_mk': instance.kodeMk,
      'nama_mk': instance.namaMk,
      'sks': instance.sks,
      'semester_wajib': instance.semesterWajib,
      'tipe_mk': instance.tipeMk,
      'deskripsi': instance.deskripsi,
      'nama_kurikulum': instance.namaKurikulum,
    };

_$MataKuliahResponseImpl _$$MataKuliahResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MataKuliahResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => MataKuliahModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$MataKuliahResponseImplToJson(
        _$MataKuliahResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$SingleMataKuliahResponseImpl _$$SingleMataKuliahResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SingleMataKuliahResponseImpl(
      data: MataKuliahModel.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$SingleMataKuliahResponseImplToJson(
        _$SingleMataKuliahResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };
