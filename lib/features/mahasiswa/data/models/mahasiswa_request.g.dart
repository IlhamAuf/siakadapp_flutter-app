// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mahasiswa_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MahasiswaRequestImpl _$$MahasiswaRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$MahasiswaRequestImpl(
      prodiId: (json['prodi_id'] as num).toInt(),
      dosenPaId: (json['dosen_pa_id'] as num?)?.toInt(),
      nim: json['nim'] as String,
      namaMahasiswa: json['nama_mahasiswa'] as String,
      angkatan: (json['angkatan'] as num).toInt(),
      email: json['email'] as String,
      noTelp: json['no_telp'] as String,
      alamat: json['alamat'] as String,
      statusMahasiswa: json['status_mahasiswa'] as String,
    );

Map<String, dynamic> _$$MahasiswaRequestImplToJson(
        _$MahasiswaRequestImpl instance) =>
    <String, dynamic>{
      'prodi_id': instance.prodiId,
      'dosen_pa_id': instance.dosenPaId,
      'nim': instance.nim,
      'nama_mahasiswa': instance.namaMahasiswa,
      'angkatan': instance.angkatan,
      'email': instance.email,
      'no_telp': instance.noTelp,
      'alamat': instance.alamat,
      'status_mahasiswa': instance.statusMahasiswa,
    };
