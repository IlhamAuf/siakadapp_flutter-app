// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_mahasiswa_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterMahasiswaRequest _$RegisterMahasiswaRequestFromJson(
        Map<String, dynamic> json) =>
    RegisterMahasiswaRequest(
      mahasiswaId: (json['mahasiswa_id'] as num).toInt(),
      username: json['username'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$RegisterMahasiswaRequestToJson(
        RegisterMahasiswaRequest instance) =>
    <String, dynamic>{
      'mahasiswa_id': instance.mahasiswaId,
      'username': instance.username,
      'password': instance.password,
    };
