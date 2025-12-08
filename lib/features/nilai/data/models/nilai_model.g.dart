// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nilai_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NilaiModelImpl _$$NilaiModelImplFromJson(Map<String, dynamic> json) =>
    _$NilaiModelImpl(
      nilaiId: (json['nilai_id'] as num).toInt(),
      krsId: (json['krs_id'] as num).toInt(),
      kodeMk: json['kode_mk'] as String,
      namaMk: json['nama_mk'] as String,
      sks: (json['sks'] as num).toInt(),
      nilaiAngka: (json['nilai_angka'] as num?)?.toDouble(),
      nilaiHuruf: json['nilai_huruf'] as String?,
      nilaiBobot: (json['nilai_bobot'] as num?)?.toDouble(),
      keterangan: json['keterangan'] as String?,
      tahunAkademik: json['tahun_akademik'] as Map<String, dynamic>?,
      semester: json['semester'] as String?,
    );

Map<String, dynamic> _$$NilaiModelImplToJson(_$NilaiModelImpl instance) =>
    <String, dynamic>{
      'nilai_id': instance.nilaiId,
      'krs_id': instance.krsId,
      'kode_mk': instance.kodeMk,
      'nama_mk': instance.namaMk,
      'sks': instance.sks,
      'nilai_angka': instance.nilaiAngka,
      'nilai_huruf': instance.nilaiHuruf,
      'nilai_bobot': instance.nilaiBobot,
      'keterangan': instance.keterangan,
      'tahun_akademik': instance.tahunAkademik,
      'semester': instance.semester,
    };

_$KHSModelImpl _$$KHSModelImplFromJson(Map<String, dynamic> json) =>
    _$KHSModelImpl(
      tahunAkademik: json['tahun_akademik'] as String,
      semester: json['semester'] as String,
      ipSemester: (json['ip_semester'] as num).toDouble(),
      totalSks: (json['total_sks'] as num).toInt(),
      nilaiList: (json['nilai_list'] as List<dynamic>)
          .map((e) => NilaiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$KHSModelImplToJson(_$KHSModelImpl instance) =>
    <String, dynamic>{
      'tahun_akademik': instance.tahunAkademik,
      'semester': instance.semester,
      'ip_semester': instance.ipSemester,
      'total_sks': instance.totalSks,
      'nilai_list': instance.nilaiList,
    };

_$SemesterDataModelImpl _$$SemesterDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SemesterDataModelImpl(
      tahunAkademik: json['tahun_akademik'] as String,
      semester: json['semester'] as String,
      ipSemester: (json['ip_semester'] as num).toDouble(),
      sks: (json['sks'] as num).toInt(),
      nilaiList: (json['nilai_list'] as List<dynamic>)
          .map((e) => NilaiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SemesterDataModelImplToJson(
        _$SemesterDataModelImpl instance) =>
    <String, dynamic>{
      'tahun_akademik': instance.tahunAkademik,
      'semester': instance.semester,
      'ip_semester': instance.ipSemester,
      'sks': instance.sks,
      'nilai_list': instance.nilaiList,
    };

_$TranskripModelImpl _$$TranskripModelImplFromJson(Map<String, dynamic> json) =>
    _$TranskripModelImpl(
      ipk: (json['ipk'] as num).toDouble(),
      totalSksLulus: (json['total_sks_lulus'] as num).toInt(),
      semesterList: (json['semester_list'] as List<dynamic>)
          .map((e) => SemesterDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TranskripModelImplToJson(
        _$TranskripModelImpl instance) =>
    <String, dynamic>{
      'ipk': instance.ipk,
      'total_sks_lulus': instance.totalSksLulus,
      'semester_list': instance.semesterList,
    };

_$NilaiResponseImpl _$$NilaiResponseImplFromJson(Map<String, dynamic> json) =>
    _$NilaiResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => NilaiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$NilaiResponseImplToJson(_$NilaiResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$KHSResponseImpl _$$KHSResponseImplFromJson(Map<String, dynamic> json) =>
    _$KHSResponseImpl(
      data: KHSModel.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$KHSResponseImplToJson(_$KHSResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$TranskripResponseImpl _$$TranskripResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TranskripResponseImpl(
      data: TranskripModel.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$TranskripResponseImplToJson(
        _$TranskripResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$NilaiKelasModelImpl _$$NilaiKelasModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NilaiKelasModelImpl(
      krsId: (json['krs_id'] as num).toInt(),
      mahasiswaId: (json['mahasiswa_id'] as num).toInt(),
      namaMahasiswa: json['nama_mahasiswa'] as String,
      nim: json['nim'] as String,
      kodeMk: json['kode_mk'] as String?,
      namaMk: json['nama_mk'] as String?,
      sks: (json['sks'] as num?)?.toInt(),
      nilaiTugas: (json['nilai_tugas'] as num?)?.toDouble(),
      nilaiUts: (json['nilai_uts'] as num?)?.toDouble(),
      nilaiUas: (json['nilai_uas'] as num?)?.toDouble(),
      nilaiAkhir: (json['nilai_akhir'] as num?)?.toDouble(),
      nilaiHuruf: json['nilai_huruf'] as String?,
      sudahDiproses: json['sudah_diproses'] as bool? ?? false,
    );

Map<String, dynamic> _$$NilaiKelasModelImplToJson(
        _$NilaiKelasModelImpl instance) =>
    <String, dynamic>{
      'krs_id': instance.krsId,
      'mahasiswa_id': instance.mahasiswaId,
      'nama_mahasiswa': instance.namaMahasiswa,
      'nim': instance.nim,
      'kode_mk': instance.kodeMk,
      'nama_mk': instance.namaMk,
      'sks': instance.sks,
      'nilai_tugas': instance.nilaiTugas,
      'nilai_uts': instance.nilaiUts,
      'nilai_uas': instance.nilaiUas,
      'nilai_akhir': instance.nilaiAkhir,
      'nilai_huruf': instance.nilaiHuruf,
      'sudah_diproses': instance.sudahDiproses,
    };

_$NilaiKelasResponseImpl _$$NilaiKelasResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$NilaiKelasResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => NilaiKelasModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$NilaiKelasResponseImplToJson(
        _$NilaiKelasResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$NilaiBulkResponseImpl _$$NilaiBulkResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$NilaiBulkResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => NilaiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
      successCount: (json['success_count'] as num?)?.toInt(),
      failedCount: (json['failed_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$NilaiBulkResponseImplToJson(
        _$NilaiBulkResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
      'success_count': instance.successCount,
      'failed_count': instance.failedCount,
    };
