// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ruangan_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuanganDetailModel _$RuanganDetailModelFromJson(Map<String, dynamic> json) =>
    RuanganDetailModel(
      ruanganId: (json['ruangan_id'] as num).toInt(),
      kodeRuangan: json['kode_ruangan'] as String,
      namaRuangan: json['nama_ruangan'] as String,
      kapasitas: (json['kapasitas'] as num?)?.toInt(),
      gedung: json['gedung'] as String?,
      lantai: (json['lantai'] as num?)?.toInt(),
      fasilitas: json['fasilitas'] as String?,
      isActive: json['is_active'] as bool? ?? true,
    );

Map<String, dynamic> _$RuanganDetailModelToJson(RuanganDetailModel instance) =>
    <String, dynamic>{
      'ruangan_id': instance.ruanganId,
      'kode_ruangan': instance.kodeRuangan,
      'nama_ruangan': instance.namaRuangan,
      'kapasitas': instance.kapasitas,
      'gedung': instance.gedung,
      'lantai': instance.lantai,
      'fasilitas': instance.fasilitas,
      'is_active': instance.isActive,
    };
