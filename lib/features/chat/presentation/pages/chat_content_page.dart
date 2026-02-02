import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart'; 
import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';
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
        title: const Text('Percakapan'), 
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showChatInfo(context),
          ),
        ],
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
                  reverse: true,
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

  void _showChatInfo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (sheetContext) {
        return SafeArea(
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: GetIt.I<ChatRepository>().getParticipants(widget.conversationId).then((result) => result.getOrElse(() => [])),
            builder: (snapshotContext, snapshot) {
               if (!snapshot.hasData) return const Center(child: Padding(padding: EdgeInsets.all(16.0), child: CircularProgressIndicator()));
               
               final participants = snapshot.data!;
               final myId = widget.currentUserId;
               final me = participants.firstWhere((p) => p['user_id'] == myId, orElse: () => {});
               final isAdmin = me['participant_role'] == 'admin';
               final isMember = me.isNotEmpty;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                   ListTile(
                    leading: const Icon(Icons.group),
                    title: const Text('Anggota Komunitas'),
                    onTap: () {
                       Navigator.pop(sheetContext);
                       // /student/chat/:id/members
                       context.push('/student/chat/${widget.conversationId}/members', extra: {'isAdmin': isAdmin});
                    },
                  ),
                  if (isAdmin)
                    ListTile(
                      leading: const Icon(Icons.settings),
                      title: const Text('Pengaturan Komunitas'),
                      onTap: () {
                         Navigator.pop(sheetContext);
                         // /student/chat/:id/settings
                         context.push('/student/chat/${widget.conversationId}/settings');
                      },
                    ),
                  ListTile(
                    leading: const Icon(Icons.person_add),
                    title: const Text('Kelola Permintaan Gabung'),
                    onTap: () {
                       Navigator.pop(sheetContext);
                       _showManageRequestsDialog(context);
                    },
                  ),
                  if (isMember)
                    ListTile(
                      leading: const Icon(Icons.exit_to_app, color: Colors.red),
                      title: const Text('Keluar Komunitas', style: TextStyle(color: Colors.red)),
                      onTap: () {
                         Navigator.pop(sheetContext);
                         _confirmLeave(context);
                      },
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  void _confirmLeave(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar Komunitas?'),
        content: const Text('Anda yakin ingin keluar dari komunitas ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final result = await GetIt.I<ChatRepository>().leaveCommunity(widget.conversationId);
              result.fold(
                (l) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.message))),
                (r) {
                   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Berhasil keluar')));
                   context.pop(); // Go back to list
                },
              );
            },
             child: const Text('Keluar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showManageRequestsDialog(BuildContext context) {
    final chatBloc = context.read<ChatBloc>();
    chatBloc.add(ChatEvent.loadJoinRequests(widget.conversationId));

    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: chatBloc,
        child: AlertDialog(
          title: const Text('Permintaan Gabung'),
          content: SizedBox(
            width: double.maxFinite,
            height: 400.h,
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                if (state.isLoadingRequests) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.joinRequests.isEmpty) {
                  return const Center(child: Text('Tidak ada permintaan baru'));
                }
                return ListView.builder(
                  itemCount: state.joinRequests.length,
                  itemBuilder: (context, index) {
                    final request = state.joinRequests[index];
                    return ListTile(
                      title: Text(request.userName),
                      subtitle: Text(request.message),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.check, color: Colors.green),
                            onPressed: () {
                              context.read<ChatBloc>().add(ChatEvent.approveJoinRequest(widget.conversationId, request.userId));
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.red),
                            onPressed: () {
                              context.read<ChatBloc>().add(ChatEvent.rejectJoinRequest(widget.conversationId, request.userId));
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Tutup'),
            )
          ],
        ),
      ),
    );
  }
}
