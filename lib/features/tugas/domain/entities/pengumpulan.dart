import 'package:equatable/equatable.dart';

class Pengumpulan extends Equatable {
  final int pengumpulanId;
  final int tugasId;
  final int mahasiswaId;
  final String namaMahasiswa;
  final String fileTugas;
  final String catatan;
  final double? nilai;
  final String? komentarDosen;
  final String tanggalPengumpulan;
  final String status;

  const Pengumpulan({
    required this.pengumpulanId,
    required this.tugasId,
    required this.mahasiswaId,
    required this.namaMahasiswa,
    required this.fileTugas,
    required this.catatan,
    this.nilai,
    this.komentarDosen,
    required this.tanggalPengumpulan,
    required this.status,
  });

  @override
  List<Object?> get props => [
        pengumpulanId,
        tugasId,
        mahasiswaId,
        namaMahasiswa,
        fileTugas,
        catatan,
        nilai,
        komentarDosen,
        tanggalPengumpulan,
        status,
      ];
}
