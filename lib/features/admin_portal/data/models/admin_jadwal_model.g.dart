// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_jadwal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminJadwalModel _$AdminJadwalModelFromJson(Map<String, dynamic> json) =>
    AdminJadwalModel(
      jadwalId: (json['jadwal_id'] as num).toInt(),
      kelasId: (json['kelas_id'] as num).toInt(),
      namaKelas: json['nama_kelas'] as String?,
      mataKuliah: json['mata_kuliah'] as String?,
      kodeMk: json['kode_mk'] as String?,
      sks: (json['sks'] as num?)?.toInt(),
      dosen: json['dosen'] as String?,
      hari: json['hari'] as String,
      jamMulai: json['jam_mulai'] as String,
      jamSelesai: json['jam_selesai'] as String,
      ruanganId: (json['ruangan_id'] as num?)?.toInt(),
      ruanganKode: json['ruangan_kode'] as String?,
      ruangan: json['ruangan'] as String,
      tahunAkademik: json['tahun_akademik'] as String?,
    );

Map<String, dynamic> _$AdminJadwalModelToJson(AdminJadwalModel instance) =>
    <String, dynamic>{
      'jadwal_id': instance.jadwalId,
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
      'ruangan_kode': instance.ruanganKode,
      'ruangan': instance.ruangan,
      'tahun_akademik': instance.tahunAkademik,
    };
