// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mahasiswa_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MahasiswaModelImpl _$$MahasiswaModelImplFromJson(Map<String, dynamic> json) =>
    _$MahasiswaModelImpl(
      mahasiswaId: (json['mahasiswa_id'] as num).toInt(),
      prodiId: (json['prodi_id'] as num).toInt(),
      dosenPaId: (json['dosen_pa_id'] as num?)?.toInt(),
      nim: json['nim'] as String,
      namaMahasiswa: json['nama_mahasiswa'] as String,
      angkatan: (json['angkatan'] as num).toInt(),
      email: json['email'] as String,
      noTelp: json['no_telp'] as String?,
      alamat: json['alamat'] as String?,
      statusMahasiswa: json['status_mahasiswa'] as String,
      ipkKumulatif: (json['ipk_kumulatif'] as num?)?.toDouble(),
      totalSksLulus: (json['total_sks_lulus'] as num?)?.toInt(),
      namaProdi: json['nama_prodi'] as String?,
      namaDosenPa: json['nama_dosen_pa'] as String?,
      fotoUrl: json['foto_url'] as String?,
    );

Map<String, dynamic> _$$MahasiswaModelImplToJson(
        _$MahasiswaModelImpl instance) =>
    <String, dynamic>{
      'mahasiswa_id': instance.mahasiswaId,
      'prodi_id': instance.prodiId,
      'dosen_pa_id': instance.dosenPaId,
      'nim': instance.nim,
      'nama_mahasiswa': instance.namaMahasiswa,
      'angkatan': instance.angkatan,
      'email': instance.email,
      'no_telp': instance.noTelp,
      'alamat': instance.alamat,
      'status_mahasiswa': instance.statusMahasiswa,
      'ipk_kumulatif': instance.ipkKumulatif,
      'total_sks_lulus': instance.totalSksLulus,
      'nama_prodi': instance.namaProdi,
      'nama_dosen_pa': instance.namaDosenPa,
      'foto_url': instance.fotoUrl,
    };

_$MahasiswaResponseImpl _$$MahasiswaResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MahasiswaResponseImpl(
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => MahasiswaModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: json['message'] as String,
      pagination: json['pagination'] == null
          ? null
          : PaginationMeta.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MahasiswaResponseImplToJson(
        _$MahasiswaResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
      'pagination': instance.pagination,
    };

_$SingleMahasiswaResponseImpl _$$SingleMahasiswaResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SingleMahasiswaResponseImpl(
      data: MahasiswaModel.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$SingleMahasiswaResponseImplToJson(
        _$SingleMahasiswaResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };
