// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_studi_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProgramStudiModelImpl _$$ProgramStudiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProgramStudiModelImpl(
      prodiId: (json['prodi_id'] as num).toInt(),
      fakultasId: (json['fakultas_id'] as num).toInt(),
      kodeProdi: json['kode_prodi'] as String,
      namaProdi: json['nama_prodi'] as String,
      jenjang: json['jenjang'] as String,
      namaFakultas: json['nama_fakultas'] as String?,
    );

Map<String, dynamic> _$$ProgramStudiModelImplToJson(
        _$ProgramStudiModelImpl instance) =>
    <String, dynamic>{
      'prodi_id': instance.prodiId,
      'fakultas_id': instance.fakultasId,
      'kode_prodi': instance.kodeProdi,
      'nama_prodi': instance.namaProdi,
      'jenjang': instance.jenjang,
      'nama_fakultas': instance.namaFakultas,
    };
