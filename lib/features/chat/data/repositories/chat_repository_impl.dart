import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../data/datasources/chat_remote_datasource.dart';
import '../../data/datasources/chat_service.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/entities/message.dart';
import '../../domain/entities/join_request.dart';
import '../../data/models/join_request_model.dart';
import '../../domain/repositories/chat_repository.dart';

@LazySingleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remoteDataSource;
  final ChatService _chatService;

  ChatRepositoryImpl(this._remoteDataSource, this._chatService);

  @override
  Future<Either<Failure, List<Conversation>>> getConversations() async {
    try {
      final response = await _remoteDataSource.getConversations();
      return Right(response.data?.map((m) => m.toEntity()).toList() ?? []);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Message>>> getMessages(int conversationId, {int? limit, int? cursor}) async {
    try {
      final response = await _remoteDataSource.getMessages(conversationId, limit ?? 20, cursor);
      return Right(response.data?.map((m) => m.toEntity()).toList() ?? []);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getParticipants(int conversationId) async {
    try {
      final response = await _remoteDataSource.getParticipants(conversationId);
      final List<Map<String, dynamic>> participants =
          (response.data as List?)?.map((e) => e as Map<String, dynamic>).toList() ?? [];
      return Right(participants);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Conversation>> createConversation(String name, List<int> participantIds, String type) async {
    try {
      final response = await _remoteDataSource.createConversation({
        'name': name,
        'participants': participantIds,
        'type': type,
      });
      if (response.data == null) throw const ServerFailure('Failed to create conversation: No data returned');
      return Right(response.data!.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Conversation>>> getCommunities() async {
    try {
      final response = await _remoteDataSource.getCommunities();
      return Right(response.data?.map((m) => m.toEntity()).toList() ?? []);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Conversation>> joinCommunity(int communityId) async {
    try {
      final response = await _remoteDataSource.joinCommunity(communityId, {'message': 'Saya ingin bergabung'});
      if (response.data == null) throw const ServerFailure('Failed to join community: No data returned');
      return Right(response.data!.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }


  @override
  Future<Either<Failure, List<JoinRequest>>> getJoinRequests(int communityId) async {
    try {
      final response = await _remoteDataSource.getJoinRequests(communityId);
      return Right(response.data?.map((m) => m.toEntity()).toList() ?? []);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> approveJoinRequest(int communityId, int userId) async {
    try {
      await _remoteDataSource.approveJoinRequest(communityId, userId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> rejectJoinRequest(int communityId, int userId) async {
    try {
      await _remoteDataSource.rejectJoinRequest(communityId, userId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateCommunity(int communityId, String name, String description) async {
    try {
      final response = await _remoteDataSource.updateCommunity(communityId, {
        'name': name,
        'description': description,
      });
      // We don't check for data here because it just returns a message
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> kickMember(int communityId, int userId) async {
    try {
      await _remoteDataSource.kickMember(communityId, userId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMemberRole(int communityId, int userId, String role) async {
    try {
      await _remoteDataSource.updateMemberRole(communityId, userId, {'role': role});
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> leaveCommunity(int communityId) async {
    try {
      await _remoteDataSource.leaveCommunity(communityId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelJoinRequest(int communityId) async {
    try {
      await _remoteDataSource.cancelJoinRequest(communityId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<JoinRequest>>> getUserJoinRequests() async {
    try {
      final response = await _remoteDataSource.getUserJoinRequests();
      return Right(response.data?.map((m) => m.toEntity()).toList() ?? []);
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
