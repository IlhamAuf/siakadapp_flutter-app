// import 'dart:io'; // Removed dart:io dependency
import 'package:cross_file/cross_file.dart'; // Add cross_file
import 'package:equatable/equatable.dart';

class Absensi extends Equatable {
  final int? absensiId;
  final int pertemuanId; // Changed from krsId
  final int? pertemuanKe; // Now optional, for display only
  final String tanggal;
  final String statusKehadiran; // Hadir, Izin, Sakit, Alpha
  final double? latitude;
  final double? longitude;
  final double? akurasiLokasi;
  final String? fotoUrl;
  final XFile? fotoFile; // Changed from File? to XFile? for Web support
  final String? catatan; // New field for optional notes

  const Absensi({
    this.absensiId,
    required this.pertemuanId,
    this.pertemuanKe,
    required this.tanggal,
    required this.statusKehadiran,
    this.latitude,
    this.longitude,
    this.akurasiLokasi,
    this.fotoUrl,
    this.fotoFile,
    this.catatan,
  });

  @override
  List<Object?> get props => [
        absensiId,
        pertemuanId,
        pertemuanKe,
        tanggal,
        statusKehadiran,
        latitude,
        longitude,
        akurasiLokasi,
        fotoUrl,
        fotoFile,
        catatan,
      ];
}
