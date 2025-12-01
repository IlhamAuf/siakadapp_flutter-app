// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_dosen_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterDosenRequest _$RegisterDosenRequestFromJson(
        Map<String, dynamic> json) =>
    RegisterDosenRequest(
      dosenId: (json['dosen_id'] as num).toInt(),
      username: json['username'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$RegisterDosenRequestToJson(
        RegisterDosenRequest instance) =>
    <String, dynamic>{
      'dosen_id': instance.dosenId,
      'username': instance.username,
      'password': instance.password,
    };
