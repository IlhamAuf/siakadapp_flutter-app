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
      totalAbsensi: (json['total_pertemuan'] as num?)?.toInt() ?? 0,
      totalHadir: (json['total_hadir'] as num?)?.toInt() ?? 0,
      totalIzin: (json['total_izin'] as num?)?.toInt() ?? 0,
      totalSakit: (json['total_sakit'] as num?)?.toInt() ?? 0,
      totalAlpha: (json['total_alpha'] as num?)?.toInt() ?? 0,
      persentaseKehadiran:
          (json['persentase_hadir'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$AbsensiStatsModelImplToJson(
        _$AbsensiStatsModelImpl instance) =>
    <String, dynamic>{
      'total_pertemuan': instance.totalAbsensi,
      'total_hadir': instance.totalHadir,
      'total_izin': instance.totalIzin,
      'total_sakit': instance.totalSakit,
      'total_alpha': instance.totalAlpha,
      'persentase_hadir': instance.persentaseKehadiran,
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
