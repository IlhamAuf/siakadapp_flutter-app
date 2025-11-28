// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tugas_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TugasModelImpl _$$TugasModelImplFromJson(Map<String, dynamic> json) =>
    _$TugasModelImpl(
      tugasId: (json['tugas_id'] as num).toInt(),
      kelasId: (json['kelas_id'] as num).toInt(),
      judul: json['judul'] as String,
      deskripsi: json['deskripsi'] as String,
      deadline: json['deadline'] as String,
      jenis: json['jenis'] as String,
      fileSoal: json['file_soal'] as String,
      nilai: (json['nilai'] as num?)?.toDouble(),
      komentarDosen: json['komentar_dosen'] as String?,
      fileTugas: json['file_tugas'] as String?,
      catatan: json['catatan'] as String?,
    );

Map<String, dynamic> _$$TugasModelImplToJson(_$TugasModelImpl instance) =>
    <String, dynamic>{
      'tugas_id': instance.tugasId,
      'kelas_id': instance.kelasId,
      'judul': instance.judul,
      'deskripsi': instance.deskripsi,
      'deadline': instance.deadline,
      'jenis': instance.jenis,
      'file_soal': instance.fileSoal,
      'nilai': instance.nilai,
      'komentar_dosen': instance.komentarDosen,
      'file_tugas': instance.fileTugas,
      'catatan': instance.catatan,
    };
