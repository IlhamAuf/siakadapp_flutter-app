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
  });
}
