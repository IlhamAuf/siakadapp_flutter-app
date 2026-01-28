// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conflict_check_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConflictCheckModel _$ConflictCheckModelFromJson(Map<String, dynamic> json) =>
    ConflictCheckModel(
      hasConflict: json['has_conflict'] as bool,
      message: json['message'] as String,
      conflictingSlot: json['conflicting_slot'] == null
          ? null
          : ConflictingSlot.fromJson(
              json['conflicting_slot'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConflictCheckModelToJson(ConflictCheckModel instance) =>
    <String, dynamic>{
      'has_conflict': instance.hasConflict,
      'message': instance.message,
      'conflicting_slot': instance.conflictingSlot,
    };

ConflictingSlot _$ConflictingSlotFromJson(Map<String, dynamic> json) =>
    ConflictingSlot(
      jadwalId: (json['jadwal_id'] as num).toInt(),
      kelasId: (json['kelas_id'] as num).toInt(),
      namaKelas: json['nama_kelas'] as String,
      mataKuliah: json['mata_kuliah'] as String,
      dosen: json['dosen'] as String,
      hari: json['hari'] as String,
      jamMulai: json['jam_mulai'] as String,
      jamSelesai: json['jam_selesai'] as String,
    );

Map<String, dynamic> _$ConflictingSlotToJson(ConflictingSlot instance) =>
    <String, dynamic>{
      'jadwal_id': instance.jadwalId,
      'kelas_id': instance.kelasId,
      'nama_kelas': instance.namaKelas,
      'mata_kuliah': instance.mataKuliah,
      'dosen': instance.dosen,
      'hari': instance.hari,
      'jam_mulai': instance.jamMulai,
      'jam_selesai': instance.jamSelesai,
    };
