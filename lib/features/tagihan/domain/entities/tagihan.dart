import 'package:equatable/equatable.dart';

class Tagihan extends Equatable {
  final int tagihanId;
  final String jenisTagihan;
  final String semester;
  final double jumlah;
  final String statusBayar;
  final DateTime tanggalJatuhTempo;
  final DateTime? tanggalBayar;

  const Tagihan({
    required this.tagihanId,
    required this.jenisTagihan,
    required this.semester,
    required this.jumlah,
    required this.statusBayar,
    required this.tanggalJatuhTempo,
    this.tanggalBayar,
  });

  @override
  List<Object?> get props => [
        tagihanId,
        jenisTagihan,
        semester,
        jumlah,
        statusBayar,
        tanggalJatuhTempo,
        tanggalBayar,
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
