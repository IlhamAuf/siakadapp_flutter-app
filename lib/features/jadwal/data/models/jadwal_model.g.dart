// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jadwal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JadwalModelImpl _$$JadwalModelImplFromJson(Map<String, dynamic> json) =>
    _$JadwalModelImpl(
      jadwalId: (json['jadwal_id'] as num).toInt(),
      krsId: (json['krs_id'] as num?)?.toInt(),
      kelasId: (json['kelas_id'] as num).toInt(),
      namaKelas: json['nama_kelas'] as String,
      mataKuliah: json['mata_kuliah'] as String,
      kodeMk: json['kode_mk'] as String,
      sks: (json['sks'] as num).toInt(),
      dosen: json['dosen'] as String,
      hari: json['hari'] as String,
      jamMulai: json['jam_mulai'] as String,
      jamSelesai: json['jam_selesai'] as String,
      ruanganId: (json['ruangan_id'] as num?)?.toInt(),
      ruangan: json['ruangan'] as String,
      tahunAkademik: json['tahun_akademik'] as String,
      pertemuanKe: (json['pertemuan_ke'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$JadwalModelImplToJson(_$JadwalModelImpl instance) =>
    <String, dynamic>{
      'jadwal_id': instance.jadwalId,
      'krs_id': instance.krsId,
      'kelas_id': instance.kelasId,
      'nama_kelas': instance.namaKelas,
      'mata_kuliah': instance.mataKuliah,
      'kode_mk': instance.kodeMk,
      'sks': instance.sks,
      'dosen': instance.dosen,
      'hari': instance.hari,
      'jam_mulai': instance.jamMulai,
      'jam_selesai': instance.jamSelesai,
      'ruangan_id': instance.ruanganId,
      'ruangan': instance.ruangan,
      'tahun_akademik': instance.tahunAkademik,
      'pertemuan_ke': instance.pertemuanKe,
    };

_$JadwalResponseImpl _$$JadwalResponseImplFromJson(Map<String, dynamic> json) =>
    _$JadwalResponseImpl(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => JadwalModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$JadwalResponseImplToJson(
        _$JadwalResponseImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
