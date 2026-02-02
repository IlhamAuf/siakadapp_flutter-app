import 'dart:async';
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/message_model.dart';
import '../../domain/repositories/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';
import '../../domain/entities/message.dart';
import '../../domain/entities/conversation.dart';

@injectable
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository _repository;

  ChatBloc(this._repository) : super(const ChatState()) {
    on<ConnectChat>((event, emit) async {
      _repository.connect(event.token);
      emit(state.copyWith(isConnected: true));
    });
    
    on<DisconnectChat>((event, emit) {
      _repository.disconnect();
      emit(state.copyWith(isConnected: false));
    });

    on<LoadConversations>((event, emit) async {
      emit(state.copyWith(isLoadingConversations: true));
      final result = await _repository.getConversations();
      result.fold(
        (failure) => emit(state.copyWith(isLoadingConversations: false, failure: failure.message)),
        (conversations) => emit(state.copyWith(isLoadingConversations: false, conversations: conversations)),
      );
    });

    on<LoadMessages>((event, emit) async {
      emit(state.copyWith(isLoadingMessages: true, currentConversationId: event.conversationId));
      
      // Join the conversation via WebSocket to listen for real-time updates
      _repository.joinConversation(event.conversationId);
      
      final result = await _repository.getMessages(event.conversationId);
      result.fold(
        (failure) => emit(state.copyWith(isLoadingMessages: false, failure: failure.message)),
        (messages) => emit(state.copyWith(isLoadingMessages: false, messages: messages)),
      );
    });

    on<SendMessage>((event, emit) {
      // Optimistic Update
      final tempMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch, // Temporary ID
        conversationId: event.conversationId,
        senderId: 0, // Placeholder, assuming UI handles "me" check via external logic or we need to inject User
        content: event.content,
        createdAt: DateTime.now(),
        senderName: 'Me', // Placeholder
      );
      
      final updatedMessages = List<Message>.from(state.messages)..add(tempMessage);
      emit(state.copyWith(messages: updatedMessages));

      _repository.sendMessage(event.conversationId, event.content);
    });

    on<CreateConversation>((event, emit) async {
      emit(state.copyWith(isLoadingConversations: true));
      final result = await _repository.createConversation(event.name, event.participantIds, event.type);
      result.fold(
        (failure) => emit(state.copyWith(isLoadingConversations: false, failure: failure.message)),
        (conversation) {
           final updatedList = List<Conversation>.from(state.conversations)..insert(0, conversation);
           emit(state.copyWith(isLoadingConversations: false, conversations: updatedList));
        },
      );
    });



    on<LoadCommunities>((event, emit) async {
      emit(state.copyWith(isLoadingCommunities: true));
      final result = await _repository.getCommunities();
      result.fold(
        (failure) => emit(state.copyWith(isLoadingCommunities: false, failure: failure.message)),
        (communities) => emit(state.copyWith(isLoadingCommunities: false, communities: communities)),
      );
    });

    on<JoinCommunity>((event, emit) async {
      emit(state.copyWith(isLoadingConversations: true)); // Loading on main list as we'll add it there
      final result = await _repository.joinCommunity(event.communityId);
      result.fold(
        (failure) => emit(state.copyWith(isLoadingConversations: false, failure: failure.message)),
        (conversation) {
           final updatedList = List<Conversation>.from(state.conversations)..insert(0, conversation);
           emit(state.copyWith(isLoadingConversations: false, conversations: updatedList));
        },
      );
    });

    on<LoadJoinRequests>((event, emit) async {
      emit(state.copyWith(isLoadingRequests: true));
      final result = await _repository.getJoinRequests(event.communityId);
      result.fold(
        (failure) => emit(state.copyWith(isLoadingRequests: false, failure: failure.message)),
        (requests) => emit(state.copyWith(isLoadingRequests: false, joinRequests: requests)),
      );
    });

    on<ApproveJoinRequest>((event, emit) async {
      final result = await _repository.approveJoinRequest(event.communityId, event.userId);
      result.fold(
        (failure) => emit(state.copyWith(failure: failure.message)),
        (_) {
          // Remove from list
          final updatedList = state.joinRequests.where((r) => r.userId != event.userId).toList();
          emit(state.copyWith(joinRequests: updatedList));
        },
      );
    });

    on<RejectJoinRequest>((event, emit) async {
      final result = await _repository.rejectJoinRequest(event.communityId, event.userId);
      result.fold(
        (failure) => emit(state.copyWith(failure: failure.message)),
        (_) {
          // Remove from list
          final updatedList = state.joinRequests.where((r) => r.userId != event.userId).toList();
          emit(state.copyWith(joinRequests: updatedList));
        },
      );
    });

    on<ReceiveMessage>((event, emit) {
        if (state.currentConversationId == event.message.conversationId) {
             final updatedMessages = List<Message>.from(state.messages)..add(event.message);
             emit(state.copyWith(messages: updatedMessages));
        }
    });

    _messageSubscription = _repository.messageStream.listen((data) {
      try {
        final json = jsonDecode(data);
        if (json['type'] == 'message' && json['message'] != null) {
          final messageModel = MessageModel.fromJson(json['message']);
          add(ChatEvent.receiveMessage(messageModel.toEntity()));
        }
      } catch (e) {
        // print('Error parsing message: $e');
      }
    });
  }

  StreamSubscription? _messageSubscription;

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }
  

}
