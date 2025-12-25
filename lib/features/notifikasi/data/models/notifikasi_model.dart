import '../../domain/entities/notifikasi.dart';

class NotifikasiModel extends Notifikasi {
  const NotifikasiModel({
    required super.id,
    required super.judul,
    required super.konten,
    required super.tanggal,
    super.isRead,
    required super.tipe,
    super.dataId,
  });

  factory NotifikasiModel.fromJson(Map<String, dynamic> json) {
    return NotifikasiModel(
      id: json['id'] as int,
      judul: json['judul'] as String,
      konten: json['konten'] as String,
      tanggal: DateTime.parse(json['tanggal'] as String),
      isRead: json['is_read'] as bool? ?? false,
      tipe: _parseType(json['tipe'] as String),
      dataId: json['data_id'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'konten': konten,
      'tanggal': tanggal.toIso8601String(),
      'is_read': isRead,
      'tipe': tipe.name,
      'data_id': dataId,
    };
  }

  static NotifikasiType _parseType(String type) {
    switch (type) {
      case 'berita':
        return NotifikasiType.berita;
      case 'pengumuman':
        return NotifikasiType.pengumuman;
      case 'info':
        return NotifikasiType.info;
      default:
        return NotifikasiType.info;
    }
  }

  factory NotifikasiModel.fromEntity(Notifikasi entity) {
    return NotifikasiModel(
      id: entity.id,
      judul: entity.judul,
      konten: entity.konten,
      tanggal: entity.tanggal,
      isRead: entity.isRead,
      tipe: entity.tipe,
      dataId: entity.dataId,
    );
  }
}
