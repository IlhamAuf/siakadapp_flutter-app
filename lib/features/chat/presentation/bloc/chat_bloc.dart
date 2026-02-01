import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';
import '../../domain/entities/message.dart'; // Ensure Message is imported

@injectable
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository _repository;

  ChatBloc(this._repository) : super(const ChatState()) {
    on<ConnectChat>((event, emit) async {
      _repository.connect(event.token);
      emit(state.copyWith(isConnected: true));
      await _subscribeToMessages(emit);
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
      final result = await _repository.getMessages(event.conversationId);
      result.fold(
        (failure) => emit(state.copyWith(isLoadingMessages: false, failure: failure.message)),
        (messages) => emit(state.copyWith(isLoadingMessages: false, messages: messages)),
      );
    });

    on<SendMessage>((event, emit) {
      _repository.sendMessage(event.conversationId, event.content);
    });

    on<ReceiveMessage>((event, emit) {
        if (state.currentConversationId == event.message.conversationId) {
             final updatedMessages = List<Message>.from(state.messages)..add(event.message);
             emit(state.copyWith(messages: updatedMessages));
        }
    });
  }
  
  Future<void> _subscribeToMessages(Emitter<ChatState> emit) async {
     await emit.forEach(
       _repository.messageStream,
       onData: (data) {
          // TODO: Parse incoming JSON to Message entity and add ReceiveMessage event
          // For now, this is a placeholder
          return state; 
       },
     );
  }
}
