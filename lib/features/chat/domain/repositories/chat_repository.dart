import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/conversation.dart';
import '../entities/message.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<Conversation>>> getConversations();
  Future<Either<Failure, List<Message>>> getMessages(int conversationId, {int? limit, int? cursor});
  Future<Either<Failure, Conversation>> createConversation(String name, List<int> participantIds, String type);
  Future<Either<Failure, List<Conversation>>> getCommunities();
  Future<Either<Failure, Conversation>> joinCommunity(int communityId);
  
  // Real-time methods
  void connect(String token);
  void disconnect();
  void joinConversation(int conversationId);
  void sendMessage(int conversationId, String content);
  Stream<dynamic> get messageStream;
}
