// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pertemuan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PertemuanModelImpl _$$PertemuanModelImplFromJson(Map<String, dynamic> json) =>
    _$PertemuanModelImpl(
      pertemuanId: (json['pertemuan_id'] as num).toInt(),
      pertemuanKe: (json['pertemuan_ke'] as num).toInt(),
      kelasId: (json['kelas_id'] as num).toInt(),
      namaKelas: json['nama_kelas'] as String,
      mataKuliah: json['mata_kuliah'] as String,
      kodeMk: json['kode_mk'] as String,
      status: json['status'] as String,
      waktuMulai: json['waktu_mulai'] as String,
      windowSelesai: json['window_selesai'] as String,
      timeRemainingMinutes: (json['time_remaining_minutes'] as num).toInt(),
      canAttend: json['can_attend'] as bool,
      alreadyAttended: json['already_attended'] as bool,
      topikMateri: json['topik_materi'] as String?,
    );

Map<String, dynamic> _$$PertemuanModelImplToJson(
        _$PertemuanModelImpl instance) =>
    <String, dynamic>{
      'pertemuan_id': instance.pertemuanId,
      'pertemuan_ke': instance.pertemuanKe,
      'kelas_id': instance.kelasId,
      'nama_kelas': instance.namaKelas,
      'mata_kuliah': instance.mataKuliah,
      'kode_mk': instance.kodeMk,
      'status': instance.status,
      'waktu_mulai': instance.waktuMulai,
      'window_selesai': instance.windowSelesai,
      'time_remaining_minutes': instance.timeRemainingMinutes,
      'can_attend': instance.canAttend,
      'already_attended': instance.alreadyAttended,
      'topik_materi': instance.topikMateri,
    };

_$PertemuanListResponseImpl _$$PertemuanListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PertemuanListResponseImpl(
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => PertemuanModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$PertemuanListResponseImplToJson(
        _$PertemuanListResponseImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
