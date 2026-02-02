import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/conversation.dart';
import 'message_model.dart';

part 'conversation_model.freezed.dart';
part 'conversation_model.g.dart';

@freezed
class ConversationModel with _$ConversationModel {
  const factory ConversationModel({
    required int id,
    required String name,
    @JsonKey(name: 'last_message') MessageModel? lastMessage,
    @JsonKey(name: 'unread_count') @Default(0) int unreadCount,
    @Default('private') String type,
    String? description,
  }) = _ConversationModel;

  factory ConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ConversationModelFromJson(json);
      
  const ConversationModel._();
  
  Conversation toEntity() {
    return Conversation(
      id: id,
      name: name,
      lastMessage: lastMessage?.toEntity(),
      unreadCount: unreadCount,
      type: type,
      description: description,
    );
  }
}
