class JoinRequest {
  final int id;
  final int userId;
  final String userName;
  final String userRole;
  final String message;
  final DateTime requestedAt;

  const JoinRequest({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userRole,
    required this.message,
    required this.requestedAt,
    this.conversationId = 0, // Default for backward compatibility or when not needed
    this.status = 'pending',
  });
  
  final int conversationId;
  final String status;
}
