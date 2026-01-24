part of 'notifikasi_bloc.dart';

abstract class NotifikasiEvent extends Equatable {
  const NotifikasiEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotifications extends NotifikasiEvent {}

class MarkNotificationAsRead extends NotifikasiEvent {
  final int id;
  const MarkNotificationAsRead(this.id);

  @override
  List<Object?> get props => [id];
}

class MarkAllNotificationsAsRead extends NotifikasiEvent {}

class CheckNewNotifications extends NotifikasiEvent {}
 
class ClearLastNewNotification extends NotifikasiEvent {}
 
class MarkNewsAsRead extends NotifikasiEvent {}
