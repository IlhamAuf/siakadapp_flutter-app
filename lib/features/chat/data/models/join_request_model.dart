import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/join_request.dart';

part 'join_request_model.freezed.dart';
part 'join_request_model.g.dart';

@freezed
class JoinRequestModel with _$JoinRequestModel {
  const factory JoinRequestModel({
    required int id,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'user_name') required String userName,
    @JsonKey(name: 'user_role') required String userRole,
    required String message,
    @JsonKey(name: 'requested_at') required DateTime requestedAt,
    @JsonKey(name: 'conversation_id') @Default(0) int conversationId,
    @Default('pending') String status,
  }) = _JoinRequestModel;

  factory JoinRequestModel.fromJson(Map<String, dynamic> json) => _$JoinRequestModelFromJson(json);
}

extension JoinRequestModelX on JoinRequestModel {
  JoinRequest toEntity() {
    return JoinRequest(
      id: id,
      userId: userId,
      userName: userName,
      userRole: userRole,
      message: message,
      requestedAt: requestedAt,
      conversationId: conversationId,
      status: status,
    );
  }
}
