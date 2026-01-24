import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/failures.dart';
import '../../../berita/domain/repositories/berita_repository.dart';
import '../../domain/entities/notifikasi.dart';
import '../models/notifikasi_model.dart';
import '../../domain/repositories/notifikasi_repository.dart';


@LazySingleton(as: NotifikasiRepository)
class NotifikasiRepositoryImpl implements NotifikasiRepository {
  final SharedPreferences sharedPreferences;
  final BeritaRepository beritaRepository;

  static const String _readIdsKey = 'read_notification_ids';

  NotifikasiRepositoryImpl({
    required this.sharedPreferences,
    required this.beritaRepository,
  });

  @override
  Future<Either<Failure, List<Notifikasi>>> getNotifications() async {
    try {
      final beritaResult = await beritaRepository.getAllBerita(page: 1, perPage: 20);
      
      return beritaResult.fold(
        (failure) => Left(failure),
        (beritaList) {
          final readIds = _getReadIds();
          final notifications = beritaList.map((berita) {
            return Notifikasi(
              id: berita.id,
              judul: berita.judul,
              konten: berita.konten,
              tanggal: DateTime.parse(berita.tanggalTerbit),
              isRead: readIds.contains(berita.id.toString()),
              tipe: NotifikasiType.berita,
              dataId: berita.id,
            );
          }).toList();
          
          return Right(notifications);
        },
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }

  }

  @override
  Future<Either<Failure, void>> markAsRead(int id) async {
    try {
      final readIds = _getReadIds();
      if (!readIds.contains(id.toString())) {
        readIds.add(id.toString());
        await sharedPreferences.setStringList(_readIdsKey, readIds);
      }
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }


  @override
  Future<Either<Failure, void>> markAllAsRead() async {
    try {
      final result = await getNotifications();
      return result.fold(
        (failure) => Left(failure),
        (notifications) async {
          final readIds = notifications.map((n) => n.id.toString()).toList();
          await sharedPreferences.setStringList(_readIdsKey, readIds);
          return const Right(null);
        },
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markNewsAsRead() async {
    try {
      final result = await getNotifications();
      return result.fold(
        (failure) => Left(failure),
        (notifications) async {
          final readIds = _getReadIds();
          final newsIds = notifications
              .where((n) => n.tipe == NotifikasiType.berita)
              .map((n) => n.id.toString());
          
          for (final id in newsIds) {
            if (!readIds.contains(id)) {
              readIds.add(id);
            }
          }
          
          await sharedPreferences.setStringList(_readIdsKey, readIds);
          return const Right(null);
        },
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getUnreadCount() async {
    try {
      final result = await getNotifications();
      return result.fold(
        (failure) => Left(failure),
        (notifications) {
          final unreadCount = notifications.where((n) => !n.isRead).length;
          return Right(unreadCount);
        },
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }

  }

  List<String> _getReadIds() {
    return sharedPreferences.getStringList(_readIdsKey) ?? [];
  }
}
