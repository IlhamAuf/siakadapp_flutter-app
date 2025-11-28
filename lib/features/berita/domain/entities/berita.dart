import 'package:equatable/equatable.dart';

class Berita extends Equatable {
  final int id;
  final String judul;
  final String konten;
  final String penulis;
  final String kategori;
  final String? gambarUrl;
  final bool isPublished;
  final String tanggalTerbit;

  const Berita({
    required this.id,
    required this.judul,
    required this.konten,
    required this.penulis,
    required this.kategori,
    this.gambarUrl,
    required this.isPublished,
    required this.tanggalTerbit,
  });

  @override
  List<Object?> get props => [
        id,
        judul,
        konten,
        penulis,
        kategori,
        gambarUrl,
        isPublished,
        tanggalTerbit,
      ];
}
