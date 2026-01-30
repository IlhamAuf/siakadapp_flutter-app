// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_pertemuan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminPertemuanModel _$AdminPertemuanModelFromJson(Map<String, dynamic> json) =>
    AdminPertemuanModel(
      pertemuanId: (json['pertemuan_id'] as num).toInt(),
      pertemuanKe: (json['pertemuan_ke'] as num).toInt(),
      kelasId: (json['kelas_id'] as num).toInt(),
      namaKelas: json['nama_kelas'] as String,
      mataKuliah: json['mata_kuliah'] as String,
      kodeMk: json['kode_mk'] as String?,
      tanggalPertemuan: json['tanggal_pertemuan'] as String?,
      waktuMulai: json['waktu_mulai'] as String?,
      waktuSelesai: json['waktu_selesai'] as String?,
      jamTerjadwal: json['jam_terjadwal'] as String?,
      status: json['status'] as String,
      isAutoStarted: json['is_auto_started'] as bool? ?? false,
      topikMateri: json['topik_materi'] as String?,
      dosenNama: json['dosen_nama'] as String?,
      ruanganId: (json['ruangan_id'] as num?)?.toInt(),
      ruanganNama: json['ruangan_nama'] as String?,
    );

Map<String, dynamic> _$AdminPertemuanModelToJson(
        AdminPertemuanModel instance) =>
    <String, dynamic>{
      'pertemuan_id': instance.pertemuanId,
      'pertemuan_ke': instance.pertemuanKe,
      'kelas_id': instance.kelasId,
      'nama_kelas': instance.namaKelas,
      'mata_kuliah': instance.mataKuliah,
      'kode_mk': instance.kodeMk,
      'tanggal_pertemuan': instance.tanggalPertemuan,
      'waktu_mulai': instance.waktuMulai,
      'waktu_selesai': instance.waktuSelesai,
      'jam_terjadwal': instance.jamTerjadwal,
      'status': instance.status,
      'is_auto_started': instance.isAutoStarted,
      'topik_materi': instance.topikMateri,
      'dosen_nama': instance.dosenNama,
      'ruangan_id': instance.ruanganId,
      'ruangan_nama': instance.ruanganNama,
    };

AdminPertemuanListResponse _$AdminPertemuanListResponseFromJson(
        Map<String, dynamic> json) =>
    AdminPertemuanListResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => AdminPertemuanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AdminPertemuanListResponseToJson(
        AdminPertemuanListResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
