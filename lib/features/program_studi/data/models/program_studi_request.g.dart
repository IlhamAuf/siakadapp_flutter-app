// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_studi_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProgramStudiRequestImpl _$$ProgramStudiRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$ProgramStudiRequestImpl(
      fakultasId: (json['fakultas_id'] as num).toInt(),
      kodeProdi: json['kode_prodi'] as String,
      namaProdi: json['nama_prodi'] as String,
      jenjang: json['jenjang'] as String,
    );

Map<String, dynamic> _$$ProgramStudiRequestImplToJson(
        _$ProgramStudiRequestImpl instance) =>
    <String, dynamic>{
      'fakultas_id': instance.fakultasId,
      'kode_prodi': instance.kodeProdi,
      'nama_prodi': instance.namaProdi,
      'jenjang': instance.jenjang,
    };
