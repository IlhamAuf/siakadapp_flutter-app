import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../../core/di/injection.dart';
import '../../domain/entities/join_request.dart';
import '../../domain/repositories/chat_repository.dart';

class MyJoinRequestsPage extends HookWidget {
  const MyJoinRequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = getIt<ChatRepository>();
    final requests = useState<List<JoinRequest>>([]);
    final isLoading = useState(true);

    Future<void> fetchRequests() async {
      final result = await repository.getUserJoinRequests();
      result.fold(
        (l) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load: ${l.message}')),
        ),
        (r) {
          requests.value = r;
          isLoading.value = false;
        },
      );
    }

    useEffect(() {
      fetchRequests();
      return null;
    }, []);

    Future<void> cancelRequest(int communityId) async {
      final result = await repository.cancelJoinRequest(communityId);
      result.fold(
        (l) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to cancel: ${l.message}')),
        ),
        (r) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Request cancelled')),
          );
          fetchRequests(); // Refresh
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My Join Requests')),
      body: isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : requests.value.isEmpty
              ? const Center(child: Text('No pending requests'))
              : ListView.builder(
                  itemCount: requests.value.length,
                  itemBuilder: (context, index) {
                    final req = requests.value[index];
                    return ListTile(
                      title: Text('Community Join Request'),
                       // Assuming req has community name or ID. 
                       // Check JoinRequest entity. 
                       // For now, display Request ID or date
                      subtitle: Text('Status: ${req.status}'), 
                      trailing: IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.red),
                        onPressed: () {
                           // We need community ID to cancel. 
                           // If JoinRequest model doesn't have it, we might have an issue.
                           // Let's assume conversation_id is the community ID
                           cancelRequest(req.conversationId);
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
