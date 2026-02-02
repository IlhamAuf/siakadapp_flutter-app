// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JoinRequestModelImpl _$$JoinRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$JoinRequestModelImpl(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      userName: json['user_name'] as String,
      userRole: json['user_role'] as String,
      message: json['message'] as String,
      requestedAt: DateTime.parse(json['requested_at'] as String),
      conversationId: (json['conversation_id'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? 'pending',
    );

Map<String, dynamic> _$$JoinRequestModelImplToJson(
        _$JoinRequestModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_role': instance.userRole,
      'message': instance.message,
      'requested_at': instance.requestedAt.toIso8601String(),
      'conversation_id': instance.conversationId,
      'status': instance.status,
    };
