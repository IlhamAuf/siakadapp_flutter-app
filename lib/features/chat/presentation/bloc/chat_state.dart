import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/entities/message.dart';
import '../../domain/entities/join_request.dart';

part 'chat_state.freezed.dart';

@freezed
class ChatState with _$ChatState {
  const factory ChatState({
    @Default(false) bool isConnected,
    @Default(false) bool isLoadingConversations,
    @Default(false) bool isLoadingMessages,
    @Default([]) List<Conversation> conversations,
    @Default([]) List<Conversation> communities,
    @Default(false) bool isLoadingCommunities,
    @Default([]) List<JoinRequest> joinRequests,
    @Default(false) bool isLoadingRequests,
    @Default([]) List<Message> messages,
    @Default(null) int? currentConversationId,
    @Default(null) String? failure,
  }) = _ChatState;
}
