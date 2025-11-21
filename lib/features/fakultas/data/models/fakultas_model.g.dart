// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fakultas_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FakultasModelImpl _$$FakultasModelImplFromJson(Map<String, dynamic> json) =>
    _$FakultasModelImpl(
      fakultasId: (json['fakultas_id'] as num).toInt(),
      kodeFakultas: json['kode_fakultas'] as String,
      namaFakultas: json['nama_fakultas'] as String,
    );

Map<String, dynamic> _$$FakultasModelImplToJson(_$FakultasModelImpl instance) =>
    <String, dynamic>{
      'fakultas_id': instance.fakultasId,
      'kode_fakultas': instance.kodeFakultas,
      'nama_fakultas': instance.namaFakultas,
    };

_$FakultasResponseImpl _$$FakultasResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$FakultasResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => FakultasModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$FakultasResponseImplToJson(
        _$FakultasResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };
