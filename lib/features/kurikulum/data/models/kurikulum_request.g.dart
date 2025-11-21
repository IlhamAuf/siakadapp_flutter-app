// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kurikulum_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$KurikulumRequestImpl _$$KurikulumRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$KurikulumRequestImpl(
      prodiId: (json['prodi_id'] as num).toInt(),
      kodeKurikulum: json['kode_kurikulum'] as String,
      namaKurikulum: json['nama_kurikulum'] as String,
      tahunMulai: (json['tahun_mulai'] as num).toInt(),
      statusKurikulum: json['status_kurikulum'] as bool,
    );

Map<String, dynamic> _$$KurikulumRequestImplToJson(
        _$KurikulumRequestImpl instance) =>
    <String, dynamic>{
      'prodi_id': instance.prodiId,
      'kode_kurikulum': instance.kodeKurikulum,
      'nama_kurikulum': instance.namaKurikulum,
      'tahun_mulai': instance.tahunMulai,
      'status_kurikulum': instance.statusKurikulum,
    };
