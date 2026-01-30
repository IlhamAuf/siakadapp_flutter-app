// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ruangan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuanganModel _$RuanganModelFromJson(Map<String, dynamic> json) => RuanganModel(
      ruanganId: (json['ruangan_id'] as num).toInt(),
      kodeRuangan: json['kode_ruangan'] as String,
      namaRuangan: json['nama_ruangan'] as String,
    );

Map<String, dynamic> _$RuanganModelToJson(RuanganModel instance) =>
    <String, dynamic>{
      'ruangan_id': instance.ruanganId,
      'kode_ruangan': instance.kodeRuangan,
      'nama_ruangan': instance.namaRuangan,
    };
