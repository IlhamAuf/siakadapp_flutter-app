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

_$ProgramStudiResponseImpl _$$ProgramStudiResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ProgramStudiResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => ProgramStudiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$ProgramStudiResponseImplToJson(
        _$ProgramStudiResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$SingleProgramStudiResponseImpl _$$SingleProgramStudiResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SingleProgramStudiResponseImpl(
      data: ProgramStudiModel.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$SingleProgramStudiResponseImplToJson(
        _$SingleProgramStudiResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };
