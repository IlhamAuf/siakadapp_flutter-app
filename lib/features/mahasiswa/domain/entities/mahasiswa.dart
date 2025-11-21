import 'package:equatable/equatable.dart';

class Mahasiswa extends Equatable {
  final int mahasiswaId;
  final int prodiId;
  final int? dosenPaId;
  final String nim;
  final String namaMahasiswa;
  final int angkatan;
  final String email;
  final String noTelp;
  final String alamat;
  final String statusMahasiswa;
  final double? ipkKumulatif;
  final int? totalSksLulus;
  final String? namaProdi;
  final String? namaDosenPa;

  const Mahasiswa({
    required this.mahasiswaId,
    required this.prodiId,
    this.dosenPaId,
    required this.nim,
    required this.namaMahasiswa,
    required this.angkatan,
    required this.email,
    required this.noTelp,
    required this.alamat,
    required this.statusMahasiswa,
    this.ipkKumulatif,
    this.totalSksLulus,
    this.namaProdi,
    this.namaDosenPa,
  });

  @override
  List<Object?> get props => [
        mahasiswaId,
        prodiId,
        dosenPaId,
        nim,
        namaMahasiswa,
        angkatan,
        email,
        noTelp,
        alamat,
        statusMahasiswa,
        ipkKumulatif,
        totalSksLulus,
        namaProdi,
        namaDosenPa,
      ];
}
