import 'package:equatable/equatable.dart';

enum NotifikasiType { berita, pengumuman, info }

class Notifikasi extends Equatable {
  final int id;
  final String judul;
  final String konten;
  final DateTime tanggal;
  final bool isRead;
  final NotifikasiType tipe;
  final int? dataId;

  const Notifikasi({
    required this.id,
    required this.judul,
    required this.konten,
    required this.tanggal,
    this.isRead = false,
    required this.tipe,
    this.dataId,
  });

  Notifikasi copyWith({
    int? id,
    String? judul,
    String? konten,
    DateTime? tanggal,
    bool? isRead,
    NotifikasiType? tipe,
    int? dataId,
  }) {
    return Notifikasi(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      konten: konten ?? this.konten,
      tanggal: tanggal ?? this.tanggal,
      isRead: isRead ?? this.isRead,
      tipe: tipe ?? this.tipe,
      dataId: dataId ?? this.dataId,
    );
  }

  @override
  List<Object?> get props => [id, judul, konten, tanggal, isRead, tipe, dataId];
}
