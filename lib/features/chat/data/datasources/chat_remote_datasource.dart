import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/conversation_model.dart';
import '../models/message_model.dart';
import '../models/chat_response_model.dart';
import '../models/join_request_model.dart';

part 'chat_remote_datasource.g.dart';

@lazySingleton
@RestApi()
abstract class ChatRemoteDataSource {
  @factoryMethod
  factory ChatRemoteDataSource(@Named('chatDio') Dio dio) = _ChatRemoteDataSource;

  @GET('/conversations')
  Future<ChatResponseModel<List<ConversationModel>>> getConversations();

  @GET('/conversations/{conversationId}/messages')
  Future<ChatResponseModel<List<MessageModel>>> getMessages(
    @Path('conversationId') int conversationId,
    @Query('limit') int limit,
    @Query('cursor') int? cursor,
  );

  @POST('/conversations')
  Future<ChatResponseModel<ConversationModel>> createConversation(@Body() Map<String, dynamic> body);

  @GET('/communities')
  Future<ChatResponseModel<List<ConversationModel>>> getCommunities();

  @POST('/communities/{communityId}/join')
  Future<ChatResponseModel<ConversationModel>> joinCommunity(
    @Path('communityId') int communityId,
    @Body() Map<String, dynamic> body,
  );

  @GET('/communities/{communityId}/requests')
  Future<ChatResponseModel<List<JoinRequestModel>>> getJoinRequests(
    @Path('communityId') int communityId,
  );

  @POST('/communities/{communityId}/requests/{userId}/approve')
  Future<ChatResponseModel<dynamic>> approveJoinRequest(
    @Path('communityId') int communityId,
    @Path('userId') int userId,
  );

  @POST('/communities/{communityId}/requests/{userId}/reject')
  Future<ChatResponseModel<dynamic>> rejectJoinRequest(
    @Path('communityId') int communityId,
    @Path('userId') int userId,
  );
}
