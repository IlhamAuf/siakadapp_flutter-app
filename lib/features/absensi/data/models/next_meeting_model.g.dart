// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'next_meeting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NextMeetingModelImpl _$$NextMeetingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NextMeetingModelImpl(
      krsId: (json['krs_id'] as num).toInt(),
      lastPertemuan: (json['last_pertemuan'] as num).toInt(),
      nextPertemuan: (json['next_pertemuan'] as num).toInt(),
      isEligible: json['is_eligible'] as bool,
      maxPertemuan: (json['max_pertemuan'] as num).toInt(),
      info: json['info'] as String,
    );

Map<String, dynamic> _$$NextMeetingModelImplToJson(
        _$NextMeetingModelImpl instance) =>
    <String, dynamic>{
      'krs_id': instance.krsId,
      'last_pertemuan': instance.lastPertemuan,
      'next_pertemuan': instance.nextPertemuan,
      'is_eligible': instance.isEligible,
      'max_pertemuan': instance.maxPertemuan,
      'info': instance.info,
    };
