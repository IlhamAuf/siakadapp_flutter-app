import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/absensi.dart';
import '../entities/next_meeting.dart';
import '../../data/models/absensi_model.dart';

abstract class AbsensiRepository {
  Future<Either<Failure, void>> absenMasuk(Absensi absensi);
  Future<Either<Failure, List<AbsensiModel>>> getAbsensiByKrs(int krsId);
  Future<Either<Failure, AbsensiStatsModel>> getAbsensiStats({int? tahunAkademikId});
  Future<Either<Failure, NextMeeting>> getNextMeeting(int krsId);
}
