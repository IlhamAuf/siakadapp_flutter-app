import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';
import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<ChatBloc>()..add(const ChatEvent.loadConversations()),
      child: const ChatListView(),
    );
  }
}

class ChatListView extends StatelessWidget {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesan'),
        elevation: 0,
         backgroundColor: Colors.white,
         foregroundColor: Colors.black,
      ),
      body: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, state) {
          if (state.isLoadingConversations) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (state.conversations.isEmpty) {
            return Center(child: Text('Belum ada percakapan', style: TextStyle(color: Colors.grey[600])));
          }

          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: state.conversations.length,
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final conversation = state.conversations[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                  child: Text(conversation.name[0]),
                ),
                title: Text(conversation.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                  conversation.lastMessage?.content ?? 'Belum ada pesan',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: conversation.unreadCount > 0 
                  ? Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        conversation.unreadCount.toString(),
                         style: const TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ) 
                  : null,
                onTap: () {
                   context.push('/student/chat/${conversation.id}');
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement New Chat / Contact Selection
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
