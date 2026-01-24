part of 'notifikasi_bloc.dart';

enum NotifikasiStatus { initial, loading, success, failure }

class NotifikasiState extends Equatable {
  final NotifikasiStatus status;
  final List<Notifikasi> notifications;
  final int unreadCount;
  final String? message;
  final Notifikasi? lastNewNotification;

  const NotifikasiState({
    this.status = NotifikasiStatus.initial,
    this.notifications = const [],
    this.unreadCount = 0,
    this.message,
    this.lastNewNotification,
  });

  NotifikasiState copyWith({
    NotifikasiStatus? status,
    List<Notifikasi>? notifications,
    int? unreadCount,
    String? message,
    Notifikasi? lastNewNotification,
    bool clearLastNewNotification = false,
  }) {
    return NotifikasiState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
      message: message ?? this.message,
      lastNewNotification: clearLastNewNotification ? null : (lastNewNotification ?? this.lastNewNotification),
    );
  }

  @override
  List<Object?> get props => [status, notifications, unreadCount, message, lastNewNotification];
}
