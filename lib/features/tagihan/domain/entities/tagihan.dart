import 'package:equatable/equatable.dart';
import '../../../../features/mahasiswa/domain/entities/mahasiswa.dart';
import '../../../../features/tahun_akademik/domain/entities/tahun_akademik.dart';

class Tagihan extends Equatable {
  final int tagihanId;
  final int mahasiswaId;
  final int tahunAkademikId;
  final double jumlahTagihan;
  final String deskripsi;
  final String tanggalTerbit;
  final String tanggalJatuhTempo;
  final String statusPembayaran;
  final Mahasiswa? mahasiswa;
  final TahunAkademik? tahunAkademik;

  const Tagihan({
    required this.tagihanId,
    required this.mahasiswaId,
    required this.tahunAkademikId,
    required this.jumlahTagihan,
    required this.deskripsi,
    required this.tanggalTerbit,
    required this.tanggalJatuhTempo,
    required this.statusPembayaran,
    this.mahasiswa,
    this.tahunAkademik,
  });

  @override
  List<Object?> get props => [
        tagihanId,
        mahasiswaId,
        tahunAkademikId,
        jumlahTagihan,
        deskripsi,
        tanggalTerbit,
        tanggalJatuhTempo,
        statusPembayaran,
        mahasiswa,
        tahunAkademik,
      ];
}
