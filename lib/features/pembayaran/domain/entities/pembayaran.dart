import 'package:equatable/equatable.dart';
import '../../../../features/mahasiswa/domain/entities/mahasiswa.dart';
import '../../../../features/tagihan/domain/entities/tagihan.dart';

class Pembayaran extends Equatable {
  final int pembayaranId;
  final int tagihanId;
  final int mahasiswaId;
  final double jumlahBayar;
  final String tanggalBayar;
  final String metodeBayar;
  final String buktiBayar;
  final Mahasiswa? mahasiswa;
  final Tagihan? tagihan;

  const Pembayaran({
    required this.pembayaranId,
    required this.tagihanId,
    required this.mahasiswaId,
    required this.jumlahBayar,
    required this.tanggalBayar,
    required this.metodeBayar,
    required this.buktiBayar,
    this.mahasiswa,
    this.tagihan,
  });

  @override
  List<Object?> get props => [
        pembayaranId,
        tagihanId,
        mahasiswaId,
        jumlahBayar,
        tanggalBayar,
        metodeBayar,
        buktiBayar,
        mahasiswa,
        tagihan,
      ];
}
