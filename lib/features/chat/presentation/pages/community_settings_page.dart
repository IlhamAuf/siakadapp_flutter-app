import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../domain/repositories/chat_repository.dart';

class CommunitySettingsPage extends HookWidget {
  final int communityId;

  const CommunitySettingsPage({super.key, required this.communityId});

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController();
    final descController = useTextEditingController();
    final isLoading = useState(true);
    final isSaving = useState(false);
    final repository = getIt<ChatRepository>();

    Future<void> fetchDetails() async {
      // For now, we fetch all communities and find the one. 
      // Ideally we should have getConversation(id) or getCommunity(id).
      final result = await repository.getCommunities();
      result.fold(
        (l) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load: ${l.message}')),
        ),
        (r) {
          try {
             final community = r.firstWhere((c) => c.id == communityId);
             nameController.text = community.name;
             descController.text = community.description ?? '';
             isLoading.value = false;
          } catch (e) {
             ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Community not found')),
            );
          }
        },
      );
    }

    useEffect(() {
      fetchDetails();
      return null;
    }, []);

    Future<void> saveSettings() async {
      isSaving.value = true;
      final result = await repository.updateCommunity(
        communityId,
        nameController.text,
        descController.text,
      );

      isSaving.value = false;
      result.fold(
        (l) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update: ${l.message}')),
        ),
        (r) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Community updated successfully')),
          );
          context.pop(true);
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Settings'),
        actions: [
          IconButton(
            icon: isSaving.value
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.check),
            onPressed: (isLoading.value || isSaving.value) ? null : saveSettings,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Community Name'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Description',
                alignLabelWithHint: true,
              ),
              maxLines: 4,
            ),
          ],
        ),
      ),
    );
  }
}
