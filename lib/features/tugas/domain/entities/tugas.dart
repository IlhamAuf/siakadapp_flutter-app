import 'package:equatable/equatable.dart';

class Tugas extends Equatable {
  final int tugasId;
  final int kelasId;
  final String judul;
  final String deskripsi;
  final String deadline;
  final String jenis;
  final String fileSoal;
  final double? nilai;
  final String? komentarDosen;
  final String? fileTugas;
  final String? catatan;

  const Tugas({
    required this.tugasId,
    required this.kelasId,
    required this.judul,
    required this.deskripsi,
    required this.deadline,
    required this.jenis,
    required this.fileSoal,
    this.nilai,
    this.komentarDosen,
    this.fileTugas,
    this.catatan,
  });

  @override
  List<Object?> get props => [
        tugasId,
        kelasId,
        judul,
        deskripsi,
        deadline,
        jenis,
        fileSoal,
        nilai,
        komentarDosen,
        fileTugas,
        catatan,
      ];
}
