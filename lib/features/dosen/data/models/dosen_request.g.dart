// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dosen_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DosenRequestImpl _$$DosenRequestImplFromJson(Map<String, dynamic> json) =>
    _$DosenRequestImpl(
      prodiId: (json['prodi_id'] as num).toInt(),
      nidn: json['nidn'] as String,
      namaDosen: json['nama_dosen'] as String,
      email: json['email'] as String,
      noTelp: json['no_telp'] as String,
    );

Map<String, dynamic> _$$DosenRequestImplToJson(_$DosenRequestImpl instance) =>
    <String, dynamic>{
      'prodi_id': instance.prodiId,
      'nidn': instance.nidn,
      'nama_dosen': instance.namaDosen,
      'email': instance.email,
      'no_telp': instance.noTelp,
    };
