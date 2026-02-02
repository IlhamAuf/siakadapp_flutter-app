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
      body: BlocListener<ChatBloc, ChatState>(
        listener: (context, state) {
          if (state.failure != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.failure!), backgroundColor: Colors.red),
            );
          }
          // Optional: Show success message if we could distinguish it? 
          // For now, failure handling is most critical.
        },
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<ChatBloc>().add(const ChatEvent.loadConversations());
          },
          child: BlocBuilder<ChatBloc, ChatState>(
            builder: (context, state) {
              if (state.isLoadingConversations && state.conversations.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              
              if (state.conversations.isEmpty) {
              return Stack(
                children: [
                  ListView(), // Ensures RefreshIndicator works even when empty
                  Center(child: Text('Belum ada percakapan', style: TextStyle(color: Colors.grey[600]))),
                ],
              );
            }

            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16.w),
              itemCount: state.conversations.length,
              separatorBuilder: (context, index) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final conversation = state.conversations[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    child: Text(conversation.name.isNotEmpty ? conversation.name[0] : '?'),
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
      ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddOptions(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.group_add),
              title: const Text('Buat Grup Baru'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showCreateChatDialog(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.public),
              title: const Text('Gabung Komunitas'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showJoinCommunityDialog(context);
              },
            ),
             ListTile(
              leading: const Icon(Icons.pending_actions),
              title: const Text('Permintaan Gabung Saya'),
              onTap: () {
                Navigator.pop(sheetContext);
                // /student/chat/join-requests
                context.push('/student/chat/join-requests');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateChatDialog(BuildContext context) {
    String selectedType = 'private'; // private, group, community
    final TextEditingController nameController = TextEditingController();
    final TextEditingController idController = TextEditingController();
    
    // Capture the bloc from the parent context
    final chatBloc = context.read<ChatBloc>();

    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: chatBloc,
        child: StatefulBuilder(
          builder: (context, setState) {
            // Note: Use 'context' here which now has the BlocProvider.value
            return AlertDialog(
            title: const Text('Buat Percakapan Baru'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: const InputDecoration(labelText: 'Tipe Chat'),
                    items: const [
                       DropdownMenuItem(value: 'private', child: Text('Private (Personal)')),
                       DropdownMenuItem(value: 'group', child: Text('Grup (Diskusi)')),
                       DropdownMenuItem(value: 'community', child: Text('Komunitas (Publik)')),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => selectedType = value);
                    },
                  ),
                  SizedBox(height: 16.h),
                  
                  if (selectedType == 'private') ...[
                    TextField(
                      controller: idController,
                      decoration: const InputDecoration(
                        labelText: 'ID User Tujuan',
                        hintText: 'Masukkan ID Mahasiswa/Dosen',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ] else ...[
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: selectedType == 'community' ? 'Nama Komunitas' : 'Nama Grup',
                        hintText: 'Contoh: Belajar Flutter',
                      ),
                    ),
                    if (selectedType == 'group') ...[
                       SizedBox(height: 16.h),
                       TextField(
                        controller: idController,
                         decoration: const InputDecoration(
                           labelText: 'ID Anggota (Opsional)',
                           hintText: 'Contoh: 101, 102 (Pisahkan koma)',
                         ),
                       ),
                    ]
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Batal'),
              ),
              ElevatedButton(
                onPressed: () {
                  final name = nameController.text.trim();
                  final idText = idController.text.trim();
                  
                  // Validation
                  if (selectedType == 'private' && idText.isEmpty) return;
                  if (selectedType != 'private' && name.isEmpty) return;
                  
                  List<int> participants = [];
                  if (idText.isNotEmpty) {
                    try {
                       participants = idText.split(',').map((e) => int.parse(e.trim())).toList();
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ID peserta harus angka')));
                      return;
                    }
                  }

                  context.read<ChatBloc>().add(
                    ChatEvent.createConversation(name, participants, selectedType),
                  );
                  Navigator.pop(dialogContext);
                },
                child: const Text('Buat'),
              ),
            ],
          );
        },
      ),
      ),
    );
  }

  void _showJoinCommunityDialog(BuildContext context) {
    // Trigger load when dialog opens
    context.read<ChatBloc>().add(const ChatEvent.loadCommunities());
    final chatBloc = context.read<ChatBloc>();
    
    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: chatBloc,
        child: AlertDialog(
          title: const Text('Gabung Komunitas'),
          content: SizedBox(
            width: double.maxFinite,
            height: 400.h,
            child: BlocBuilder<ChatBloc, ChatState>(
            builder: (context, state) {
              if (state.isLoadingCommunities) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.communities.isEmpty) {
                 return const Center(child: Text('Tidak ada komunitas tersedia'));
              }
              return ListView.builder(
                shrinkWrap: true,
                itemCount: state.communities.length,
                itemBuilder: (context, index) {
                   final community = state.communities[index];
                   return ListTile(
                     leading: CircleAvatar(child: Text(community.name[0])),
                     title: Text(community.name),
                     trailing: ElevatedButton(
                       onPressed: () {
                          context.read<ChatBloc>().add(ChatEvent.joinCommunity(community.id));
                          Navigator.pop(dialogContext);
                          // Maybe show snackbar?
                       },
                       child: const Text('Gabung'),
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
