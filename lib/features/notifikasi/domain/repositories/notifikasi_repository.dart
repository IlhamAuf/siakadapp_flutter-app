import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/notifikasi.dart';

abstract class NotifikasiRepository {
  Future<Either<Failure, List<Notifikasi>>> getNotifications();
  Future<Either<Failure, void>> markAsRead(int id);
  Future<Either<Failure, void>> markAllAsRead();
  Future<Either<Failure, void>> markNewsAsRead();
  Future<Either<Failure, int>> getUnreadCount();
}
