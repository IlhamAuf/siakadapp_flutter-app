import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/conversation.dart';
import '../entities/message.dart';
import '../entities/join_request.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<Conversation>>> getConversations();
  Future<Either<Failure, List<Message>>> getMessages(int conversationId, {int? limit, int? cursor});
  Future<Either<Failure, List<Map<String, dynamic>>>> getParticipants(int conversationId); // Using Map for now, should map to entity
  Future<Either<Failure, Conversation>> createConversation(String name, List<int> participantIds, String type);
  Future<Either<Failure, List<Conversation>>> getCommunities();
  Future<Either<Failure, Conversation>> joinCommunity(int communityId);
  Future<Either<Failure, List<JoinRequest>>> getJoinRequests(int communityId);
  Future<Either<Failure, void>> approveJoinRequest(int communityId, int userId);
  Future<Either<Failure, void>> rejectJoinRequest(int communityId, int userId);
  
  // Community Settings & Members
  Future<Either<Failure, void>> updateCommunity(int communityId, String name, String description);
  Future<Either<Failure, void>> kickMember(int communityId, int userId);
  Future<Either<Failure, void>> updateMemberRole(int communityId, int userId, String role);
  
  // Membership Features
  Future<Either<Failure, void>> leaveCommunity(int communityId);
  Future<Either<Failure, void>> cancelJoinRequest(int communityId);
  Future<Either<Failure, List<JoinRequest>>> getUserJoinRequests();
  
  // Real-time methods
  void connect(String token);
  void disconnect();
  void joinConversation(int conversationId);
  void sendMessage(int conversationId, String content);
  Stream<dynamic> get messageStream;
}
