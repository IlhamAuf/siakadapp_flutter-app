import 'message.dart';

class Conversation {
  final int id;
  final String name;
  final Message? lastMessage;
  final int unreadCount;

  const Conversation({
    required this.id,
    required this.name,
    this.lastMessage,
    required this.unreadCount,
  });
}
