import 'package:equatable/equatable.dart';
import '../../../../features/mahasiswa/domain/entities/mahasiswa.dart';

class Tagihan extends Equatable {
  final int tagihanId;
  final int? mahasiswaId; // Add this
  final int? tahunAkademikId; // Add this
  final String jenisTagihan;
  final String semester;
  final double jumlah;
  final String statusBayar;
  final DateTime tanggalJatuhTempo;
  final DateTime? tanggalBayar;
  final DateTime? tanggalTerbit; // Add this
  final Mahasiswa? mahasiswa;

  const Tagihan({
    required this.tagihanId,
    this.mahasiswaId,
    this.tahunAkademikId, // Add this
    required this.jenisTagihan,
    required this.semester,
    required this.jumlah,
    required this.statusBayar,
    required this.tanggalJatuhTempo,
    this.tanggalBayar,
    this.tanggalTerbit, // Add this
    this.mahasiswa,
  });

  @override
  List<Object?> get props => [
        tagihanId,
        mahasiswaId,
        tahunAkademikId, // Add this
        jenisTagihan,
        semester,
        jumlah,
        statusBayar,
        tanggalJatuhTempo,
        tanggalBayar,
        tanggalTerbit, // Add this
        mahasiswa,
      ];
}

class PembayaranHistory extends Equatable {
  final int pembayaranId;
  final int tagihanId;
  final double jumlahBayar;
  final String metodeBayar;
  final DateTime tanggalBayar;
  final String? buktiUrl;

  const PembayaranHistory({
    required this.pembayaranId,
    required this.tagihanId,
    required this.jumlahBayar,
    required this.metodeBayar,
    required this.tanggalBayar,
    this.buktiUrl,
  });

  @override
  List<Object?> get props => [
        pembayaranId,
        tagihanId,
        jumlahBayar,
        metodeBayar,
        tanggalBayar,
        buktiUrl,
      ];
}
