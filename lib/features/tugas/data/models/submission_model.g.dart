// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubmissionModelImpl _$$SubmissionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubmissionModelImpl(
      submissionId: (json['submission_id'] as num).toInt(),
      tugasId: (json['tugas_id'] as num).toInt(),
      mahasiswaId: (json['mahasiswa_id'] as num).toInt(),
      namaMahasiswa: json['nama_mahasiswa'] as String,
      nim: json['nim'] as String,
      fileTugas: json['file_tugas'] as String,
      tanggalPengumpulan: json['tanggal_pengumpulan'] as String,
      nilai: (json['nilai'] as num?)?.toDouble(),
      komentarDosen: json['komentar_dosen'] as String?,
      statusPenilaian: json['status_penilaian'] as String,
    );

Map<String, dynamic> _$$SubmissionModelImplToJson(
        _$SubmissionModelImpl instance) =>
    <String, dynamic>{
      'submission_id': instance.submissionId,
      'tugas_id': instance.tugasId,
      'mahasiswa_id': instance.mahasiswaId,
      'nama_mahasiswa': instance.namaMahasiswa,
      'nim': instance.nim,
      'file_tugas': instance.fileTugas,
      'tanggal_pengumpulan': instance.tanggalPengumpulan,
      'nilai': instance.nilai,
      'komentar_dosen': instance.komentarDosen,
      'status_penilaian': instance.statusPenilaian,
    };
