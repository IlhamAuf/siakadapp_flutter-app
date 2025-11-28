// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'absensi_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AbsensiModelImpl _$$AbsensiModelImplFromJson(Map<String, dynamic> json) =>
    _$AbsensiModelImpl(
      krsId: (json['krs_id'] as num).toInt(),
      pertemuanKe: (json['pertemuan_ke'] as num).toInt(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      fotoUrl: json['foto_url'] as String,
    );

Map<String, dynamic> _$$AbsensiModelImplToJson(_$AbsensiModelImpl instance) =>
    <String, dynamic>{
      'krs_id': instance.krsId,
      'pertemuan_ke': instance.pertemuanKe,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'foto_url': instance.fotoUrl,
    };
