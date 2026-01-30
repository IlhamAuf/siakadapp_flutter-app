// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengumpulan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PengumpulanModelImpl _$$PengumpulanModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PengumpulanModelImpl(
      pengumpulanId: (json['pengumpulan_id'] as num).toInt(),
      tugasId: (json['tugas_id'] as num).toInt(),
      mahasiswaId: (json['mahasiswa_id'] as num).toInt(),
      namaMahasiswa: json['nama_mahasiswa'] as String,
      fileTugas: json['file_tugas'] as String,
      catatan: json['catatan'] as String,
      nilai: (json['nilai'] as num?)?.toDouble(),
      komentarDosen: json['komentar_dosen'] as String?,
      tanggalPengumpulan: json['tanggal_pengumpulan'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$PengumpulanModelImplToJson(
        _$PengumpulanModelImpl instance) =>
    <String, dynamic>{
      'pengumpulan_id': instance.pengumpulanId,
      'tugas_id': instance.tugasId,
      'mahasiswa_id': instance.mahasiswaId,
      'nama_mahasiswa': instance.namaMahasiswa,
      'file_tugas': instance.fileTugas,
      'catatan': instance.catatan,
      'nilai': instance.nilai,
      'komentar_dosen': instance.komentarDosen,
      'tanggal_pengumpulan': instance.tanggalPengumpulan,
      'status': instance.status,
    };
