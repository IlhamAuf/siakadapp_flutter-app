import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/notifikasi.dart';
import '../../domain/repositories/notifikasi_repository.dart';




part 'notifikasi_event.dart';
part 'notifikasi_state.dart';

@injectable
class NotifikasiBloc extends Bloc<NotifikasiEvent, NotifikasiState> {
  final NotifikasiRepository repository;

  NotifikasiBloc({required this.repository}) : super(const NotifikasiState()) {


    on<LoadNotifications>(_onLoadNotifications);
    on<MarkNotificationAsRead>(_onMarkNotificationAsRead);
    on<MarkAllNotificationsAsRead>(_onMarkAllNotificationsAsRead);
    on<CheckNewNotifications>(_onCheckNewNotifications);
    on<ClearLastNewNotification>(_onClearLastNewNotification);
    on<MarkNewsAsRead>(_onMarkNewsAsRead);
  }
 
  Future<void> _onMarkNewsAsRead(
    MarkNewsAsRead event,
    Emitter<NotifikasiState> emit,
  ) async {
    final result = await repository.markNewsAsRead();
    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (_) {
        final updatedNotifications = state.notifications.map((n) {
          if (n.tipe == NotifikasiType.berita) {
            return n.copyWith(isRead: true);
          }
          return n;
        }).toList();
        
        final unreadCount = updatedNotifications.where((n) => !n.isRead).length;
        emit(state.copyWith(
          notifications: updatedNotifications,
          unreadCount: unreadCount,
        ));
      },
    );
  }
 
  void _onClearLastNewNotification(
    ClearLastNewNotification event,
    Emitter<NotifikasiState> emit,
  ) {
    emit(state.copyWith(clearLastNewNotification: true));
  }

  Future<void> _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotifikasiState> emit,
  ) async {
    emit(state.copyWith(status: NotifikasiStatus.loading));

    final result = await repository.getNotifications();

    result.fold(
      (failure) => emit(state.copyWith(
        status: NotifikasiStatus.failure,
        message: failure.message,
      )),
      (notifications) {
        final unreadCount = notifications.where((n) => !n.isRead).length;
        emit(state.copyWith(
          status: NotifikasiStatus.success,
          notifications: notifications,
          unreadCount: unreadCount,
        ));
      },
    );
  }

  Future<void> _onMarkNotificationAsRead(
    MarkNotificationAsRead event,
    Emitter<NotifikasiState> emit,
  ) async {
    final result = await repository.markAsRead(event.id);

    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (_) {
        final updatedNotifications = state.notifications.map((n) {
          if (n.id == event.id) {
            return n.copyWith(isRead: true);
          }
          return n;
        }).toList();

        final unreadCount = updatedNotifications.where((n) => !n.isRead).length;
        emit(state.copyWith(
          notifications: updatedNotifications,
          unreadCount: unreadCount,
        ));
      },
    );
  }

  Future<void> _onMarkAllNotificationsAsRead(
    MarkAllNotificationsAsRead event,
    Emitter<NotifikasiState> emit,
  ) async {
    final result = await repository.markAllAsRead();

    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (_) {
        final updatedNotifications = state.notifications.map((n) {
          return n.copyWith(isRead: true);
        }).toList();

        emit(state.copyWith(
          notifications: updatedNotifications,
          unreadCount: 0,
        ));
      },
    );
  }

  Future<void> _onCheckNewNotifications(
    CheckNewNotifications event,
    Emitter<NotifikasiState> emit,
  ) async {
    final result = await repository.getNotifications();

    result.fold(
      (failure) => null, // Ignore failures for background check
      (notifications) {
        if (notifications.isNotEmpty) {
          final latestNotification = notifications.first;
          
          // If the latest notification is unread and different from the current lastNewNotification
          if (!latestNotification.isRead && 
              (state.lastNewNotification == null || state.lastNewNotification!.id != latestNotification.id)) {
            
            final unreadCount = notifications.where((n) => !n.isRead).length;
            emit(state.copyWith(
              notifications: notifications,
              unreadCount: unreadCount,
              lastNewNotification: latestNotification,
            ));


          } else {
            // Just update the list and count if no "new" popup needed
            final unreadCount = notifications.where((n) => !n.isRead).length;
            emit(state.copyWith(
              notifications: notifications,
              unreadCount: unreadCount,
            ));
          }
        }
      },
    );
  }
}
