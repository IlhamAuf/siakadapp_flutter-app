// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kurikulum_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$KurikulumModelImpl _$$KurikulumModelImplFromJson(Map<String, dynamic> json) =>
    _$KurikulumModelImpl(
      kurikulumId: (json['kurikulum_id'] as num).toInt(),
      prodiId: (json['prodi_id'] as num).toInt(),
      kodeKurikulum: json['kode_kurikulum'] as String,
      namaKurikulum: json['nama_kurikulum'] as String,
      tahunMulai: (json['tahun_mulai'] as num).toInt(),
      statusKurikulum: json['status_kurikulum'] as bool,
      namaProdi: json['nama_prodi'] as String?,
    );

Map<String, dynamic> _$$KurikulumModelImplToJson(
        _$KurikulumModelImpl instance) =>
    <String, dynamic>{
      'kurikulum_id': instance.kurikulumId,
      'prodi_id': instance.prodiId,
      'kode_kurikulum': instance.kodeKurikulum,
      'nama_kurikulum': instance.namaKurikulum,
      'tahun_mulai': instance.tahunMulai,
      'status_kurikulum': instance.statusKurikulum,
      'nama_prodi': instance.namaProdi,
    };
