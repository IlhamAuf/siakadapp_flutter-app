// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      userId: (json['user_id'] as num).toInt(),
      role: json['role'] as String,
      namaLengkap: json['nama_lengkap'] as String,
      email: json['email'] as String,
      mahasiswaId: (json['mahasiswa_id'] as num?)?.toInt(),
      dosenId: (json['dosen_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'role': instance.role,
      'nama_lengkap': instance.namaLengkap,
      'email': instance.email,
      'mahasiswa_id': instance.mahasiswaId,
      'dosen_id': instance.dosenId,
    };
