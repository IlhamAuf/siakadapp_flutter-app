// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dosen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DosenModelImpl _$$DosenModelImplFromJson(Map<String, dynamic> json) =>
    _$DosenModelImpl(
      dosenId: (json['dosen_id'] as num).toInt(),
      prodiId: (json['prodi_id'] as num?)?.toInt(),
      nidn: json['nidn'] as String,
      namaDosen: json['nama_dosen'] as String,
      email: json['email'] as String?,
      noTelp: json['no_telp'] as String?,
      namaProdi: json['nama_prodi'] as String?,
    );

Map<String, dynamic> _$$DosenModelImplToJson(_$DosenModelImpl instance) =>
    <String, dynamic>{
      'dosen_id': instance.dosenId,
      'prodi_id': instance.prodiId,
      'nidn': instance.nidn,
      'nama_dosen': instance.namaDosen,
      'email': instance.email,
      'no_telp': instance.noTelp,
      'nama_prodi': instance.namaProdi,
    };

_$DosenResponseImpl _$$DosenResponseImplFromJson(Map<String, dynamic> json) =>
    _$DosenResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => DosenModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$DosenResponseImplToJson(_$DosenResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$SingleDosenResponseImpl _$$SingleDosenResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SingleDosenResponseImpl(
      data: DosenModel.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$SingleDosenResponseImplToJson(
        _$SingleDosenResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };
