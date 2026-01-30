// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grading_policy_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GradingPolicyModelImpl _$$GradingPolicyModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GradingPolicyModelImpl(
      kelasId: (json['kelas_id'] as num).toInt(),
      komponenNilai: KomponenNilai.fromJson(
          json['komponen_nilai'] as Map<String, dynamic>),
      aturanPresensi: AturanPresensi.fromJson(
          json['aturan_presensi'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GradingPolicyModelImplToJson(
        _$GradingPolicyModelImpl instance) =>
    <String, dynamic>{
      'kelas_id': instance.kelasId,
      'komponen_nilai': instance.komponenNilai,
      'aturan_presensi': instance.aturanPresensi,
    };

_$KomponenNilaiImpl _$$KomponenNilaiImplFromJson(Map<String, dynamic> json) =>
    _$KomponenNilaiImpl(
      tugas: (json['tugas'] as num).toDouble(),
      uts: (json['uts'] as num).toDouble(),
      uas: (json['uas'] as num).toDouble(),
      presensi: (json['presensi'] as num).toDouble(),
    );

Map<String, dynamic> _$$KomponenNilaiImplToJson(_$KomponenNilaiImpl instance) =>
    <String, dynamic>{
      'tugas': instance.tugas,
      'uts': instance.uts,
      'uas': instance.uas,
      'presensi': instance.presensi,
    };

_$AturanPresensiImpl _$$AturanPresensiImplFromJson(Map<String, dynamic> json) =>
    _$AturanPresensiImpl(
      sakitVal: (json['sakit_val'] as num).toInt(),
      izinVal: (json['izin_val'] as num).toInt(),
      alphaVal: (json['alpha_val'] as num).toInt(),
      minKehadiran: (json['min_kehadiran'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$AturanPresensiImplToJson(
        _$AturanPresensiImpl instance) =>
    <String, dynamic>{
      'sakit_val': instance.sakitVal,
      'izin_val': instance.izinVal,
      'alpha_val': instance.alphaVal,
      'min_kehadiran': instance.minKehadiran,
    };
