import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/conversation_model.dart';
import '../models/message_model.dart';
import '../models/chat_response_model.dart';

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
  
  // Note: Sending messages is done via WebSocket, but we might have a fallback or initial create via REST?
  // The guide says "Send a text message... _send({...})" via WebSocket.
}
