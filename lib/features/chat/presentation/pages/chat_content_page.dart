import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';
import '../../domain/entities/message.dart';
import '../../../auth/data/datasources/auth_local_datasource.dart';

class ChatContentPage extends StatelessWidget {
  final int conversationId;

  const ChatContentPage({super.key, required this.conversationId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: _initData(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final token = snapshot.data!['token'] as String;
        final userId = snapshot.data!['userId'] as int;
        
        return BlocProvider(
          create: (context) => GetIt.I<ChatBloc>()
            ..add(ChatEvent.connect(token))
            ..add(ChatEvent.loadMessages(conversationId)),
          child: _ChatContentView(conversationId: conversationId, currentUserId: userId),
        );
      },
    );
  }

  Future<Map<String, dynamic>> _initData() async {
    final auth = GetIt.I<AuthLocalDataSource>();
    final token = await auth.getToken();
    final user = await auth.getUser();
    
    // Fallback if no user data found, though ideally shouldn't happen if token exists
    return {
      'token': token ?? '', 
      'userId': user?.userId ?? 0
    };
  }
}

class _ChatContentView extends StatefulWidget {
  final int conversationId;
  final int currentUserId;
  const _ChatContentView({required this.conversationId, required this.currentUserId});

  @override
  State<_ChatContentView> createState() => _ChatContentViewState();
}

class _ChatContentViewState extends State<_ChatContentView> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Percakapan'), // TODO: Get conversation name
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                if (state.isLoadingMessages) {
                  return const Center(child: CircularProgressIndicator());
                }

                // Reverse list view typically for chat
                return ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message = state.messages[index];
                    final isMe = message.senderId == widget.currentUserId || message.senderId == 0;
                    return _buildMessageBubble(message, isMe);
                  },
                );
              },
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF6366F1) : Colors.grey[200],
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.content,
              style: TextStyle(
                color: isMe ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: EdgeInsets.all(16.w),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Ketik pesan...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          IconButton(
            icon: const Icon(Icons.send),
            color: const Color(0xFF6366F1),
            onPressed: () {
              if (_textController.text.isNotEmpty) {
                context.read<ChatBloc>().add(
                  ChatEvent.sendMessage(widget.conversationId, _textController.text),
                );
                _textController.clear();
              }
            },
          ),
        ],
      ),
    );
  }
}
