import 'package:equatable/equatable.dart';

class Berita extends Equatable {
  final int beritaId;
  final String judul;
  final String konten;
  final String penulis;
  final String kategori;
  final String tanggalTerbit;

  const Berita({
    required this.beritaId,
    required this.judul,
    required this.konten,
    required this.penulis,
    required this.kategori,
    required this.tanggalTerbit,
  });

  @override
  List<Object?> get props => [
        beritaId,
        judul,
        konten,
        penulis,
        kategori,
        tanggalTerbit,
      ];
}
