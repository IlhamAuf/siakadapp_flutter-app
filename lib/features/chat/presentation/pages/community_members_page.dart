import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../../core/di/injection.dart';
import '../../domain/repositories/chat_repository.dart';

class CommunityMembersPage extends HookWidget {
  final int communityId;
  final bool isAdmin;

  const CommunityMembersPage({
    super.key, 
    required this.communityId,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    final repository = getIt<ChatRepository>();
    final members = useState<List<Map<String, dynamic>>>([]);
    final isLoading = useState(true);

    Future<void> fetchMembers() async {
      final result = await repository.getParticipants(communityId);
      result.fold(
        (l) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load: ${l.message}')),
        ),
        (r) {
          members.value = r;
          isLoading.value = false;
        },
      );
    }

    useEffect(() {
      fetchMembers();
      return null;
    }, []);

    Future<void> kickMember(int userId) async {
      final result = await repository.kickMember(communityId, userId);
      result.fold(
        (l) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to kick: ${l.message}')),
        ),
        (r) {
          fetchMembers(); // Refresh list
        },
      );
    }

    Future<void> updateRole(int userId, String role) async {
       final result = await repository.updateMemberRole(communityId, userId, role);
      result.fold(
        (l) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update: ${l.message}')),
        ),
        (r) {
          fetchMembers();
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Community Members')),
      body: isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: members.value.length,
              itemBuilder: (context, index) {
                final member = members.value[index];
                // Assuming keys based on API doc: user_id, user_name, participant_role
                final name = member['user_name'] ?? 'Unknown';
                final role = member['participant_role'] ?? 'member';
                final userId = member['user_id'];

                return ListTile(
                  leading: CircleAvatar(child: Text(name[0])),
                  title: Text(name),
                  subtitle: Text(role),
                  trailing: isAdmin
                      ? PopupMenuButton(
                          itemBuilder: (context) => [
                            const PopupMenuItem(value: 'kick', child: Text('Kick')),
                            PopupMenuItem(
                              value: 'role', 
                              child: Text(role == 'admin' ? 'Demote to Member' : 'Promote to Admin')
                            ),
                          ],
                          onSelected: (value) {
                            if (value == 'kick') {
                              kickMember(userId);
                            } else if (value == 'role') {
                              updateRole(userId, role == 'admin' ? 'member' : 'admin');
                            }
                          },
                        )
                      : null,
                );
              },
            ),
    );
  }
}
