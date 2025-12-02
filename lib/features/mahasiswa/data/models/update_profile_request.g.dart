// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateProfileRequest _$UpdateProfileRequestFromJson(
        Map<String, dynamic> json) =>
    UpdateProfileRequest(
      email: json['email'] as String?,
      noTelp: json['no_telp'] as String?,
      alamat: json['alamat'] as String?,
      fotoUrl: json['foto_url'] as String?,
    );

Map<String, dynamic> _$UpdateProfileRequestToJson(
        UpdateProfileRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'no_telp': instance.noTelp,
      'alamat': instance.alamat,
      'foto_url': instance.fotoUrl,
    };
