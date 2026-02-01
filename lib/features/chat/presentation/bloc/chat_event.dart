import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/message.dart';

part 'chat_event.freezed.dart';

@freezed
class ChatEvent with _$ChatEvent {
  const factory ChatEvent.connect(String token) = ConnectChat;
  const factory ChatEvent.disconnect() = DisconnectChat;
  const factory ChatEvent.loadConversations() = LoadConversations;
  const factory ChatEvent.loadMessages(int conversationId) = LoadMessages;
  const factory ChatEvent.sendMessage(int conversationId, String content) = SendMessage;
  const factory ChatEvent.createConversation(String name, List<int> participantIds, String type) = CreateConversation;
  const factory ChatEvent.loadCommunities() = LoadCommunities;
  const factory ChatEvent.joinCommunity(int communityId) = JoinCommunity;
  const factory ChatEvent.loadJoinRequests(int communityId) = LoadJoinRequests;
  const factory ChatEvent.approveJoinRequest(int communityId, int userId) = ApproveJoinRequest;
  const factory ChatEvent.rejectJoinRequest(int communityId, int userId) = RejectJoinRequest;
  const factory ChatEvent.receiveMessage(Message message) = ReceiveMessage;
}
