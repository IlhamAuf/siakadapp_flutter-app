// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tahun_akademik_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TahunAkademikModelImpl _$$TahunAkademikModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TahunAkademikModelImpl(
      tahunAkademikId: (json['tahun_akademik_id'] as num).toInt(),
      kodeTahun: json['kode_tahun'] as String,
      namaTahun: json['nama_tahun'] as String,
      semester: json['semester'] as String,
      isKrsOpen: json['is_krs_open'] as bool,
      isPenilaianOpen: json['is_penilaian_open'] as bool,
    );

Map<String, dynamic> _$$TahunAkademikModelImplToJson(
        _$TahunAkademikModelImpl instance) =>
    <String, dynamic>{
      'tahun_akademik_id': instance.tahunAkademikId,
      'kode_tahun': instance.kodeTahun,
      'nama_tahun': instance.namaTahun,
      'semester': instance.semester,
      'is_krs_open': instance.isKrsOpen,
      'is_penilaian_open': instance.isPenilaianOpen,
    };

_$TahunAkademikResponseImpl _$$TahunAkademikResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TahunAkademikResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => TahunAkademikModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$TahunAkademikResponseImplToJson(
        _$TahunAkademikResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };
