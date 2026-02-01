import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../data/datasources/chat_remote_datasource.dart';
import '../../data/datasources/chat_service.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';

@LazySingleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remoteDataSource;
  final ChatService _chatService;

  ChatRepositoryImpl(this._remoteDataSource, this._chatService);

  @override
  Future<Either<Failure, List<Conversation>>> getConversations() async {
    try {
      final models = await _remoteDataSource.getConversations();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Message>>> getMessages(int conversationId, {int? limit, int? cursor}) async {
    try {
      final models = await _remoteDataSource.getMessages(conversationId, limit ?? 20, cursor);
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  void connect(String token) {
    _chatService.connect(token);
  }

  @override
  void disconnect() {
    _chatService.disconnect();
  }

  @override
  void joinConversation(int conversationId) {
    _chatService.joinConversation(conversationId);
  }

  @override
  void sendMessage(int conversationId, String content) {
    _chatService.sendMessage(conversationId, content);
  }

  @override
  Stream<dynamic> get messageStream => _chatService.stream;
}
