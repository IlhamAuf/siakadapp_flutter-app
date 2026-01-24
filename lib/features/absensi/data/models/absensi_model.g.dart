// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'absensi_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AbsensiModelImpl _$$AbsensiModelImplFromJson(Map<String, dynamic> json) =>
    _$AbsensiModelImpl(
      absensiId: (json['absensi_id'] as num?)?.toInt(),
      krsId: (json['krs_id'] as num).toInt(),
      pertemuanKe: (json['pertemuan_ke'] as num).toInt(),
      tanggal: json['tanggal'] as String? ?? '-',
      statusKehadiran: json['status_kehadiran'] as String? ?? '-',
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      akurasiLokasi: (json['akurasi_lokasi'] as num?)?.toDouble(),
      fotoUrl: json['foto_url'] as String?,
    );

Map<String, dynamic> _$$AbsensiModelImplToJson(_$AbsensiModelImpl instance) =>
    <String, dynamic>{
      'absensi_id': instance.absensiId,
      'krs_id': instance.krsId,
      'pertemuan_ke': instance.pertemuanKe,
      'tanggal': instance.tanggal,
      'status_kehadiran': instance.statusKehadiran,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'akurasi_lokasi': instance.akurasiLokasi,
      'foto_url': instance.fotoUrl,
    };

_$AbsensiStatsModelImpl _$$AbsensiStatsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AbsensiStatsModelImpl(
      totalAbsensi: (json['totalAbsensi'] as num?)?.toInt() ?? 0,
      totalHadir: (json['totalHadir'] as num?)?.toInt() ?? 0,
      totalIzin: (json['totalIzin'] as num?)?.toInt() ?? 0,
      totalSakit: (json['totalSakit'] as num?)?.toInt() ?? 0,
      totalAlpha: (json['totalAlpha'] as num?)?.toInt() ?? 0,
      persentaseKehadiran:
          (json['persentaseKehadiran'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$AbsensiStatsModelImplToJson(
        _$AbsensiStatsModelImpl instance) =>
    <String, dynamic>{
      'totalAbsensi': instance.totalAbsensi,
      'totalHadir': instance.totalHadir,
      'totalIzin': instance.totalIzin,
      'totalSakit': instance.totalSakit,
      'totalAlpha': instance.totalAlpha,
      'persentaseKehadiran': instance.persentaseKehadiran,
    };

_$AbsensiResponseImpl _$$AbsensiResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AbsensiResponseImpl(
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => AbsensiModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$AbsensiResponseImplToJson(
        _$AbsensiResponseImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

_$AbsensiStatsResponseImpl _$$AbsensiStatsResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AbsensiStatsResponseImpl(
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? const AbsensiStatsModel()
          : AbsensiStatsModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AbsensiStatsResponseImplToJson(
        _$AbsensiStatsResponseImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
