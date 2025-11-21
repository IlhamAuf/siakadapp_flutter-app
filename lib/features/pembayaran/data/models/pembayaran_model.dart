import '../../../../features/mahasiswa/data/models/mahasiswa_model.dart';
import '../../../../features/mahasiswa/domain/entities/mahasiswa.dart';
import '../../../../features/tagihan/data/models/tagihan_model.dart';
import '../../../../features/tagihan/domain/entities/tagihan.dart';
import '../../domain/entities/pembayaran.dart';

class PembayaranModel extends Pembayaran {
  const PembayaranModel({
    required super.pembayaranId,
    required super.tagihanId,
    required super.mahasiswaId,
    required super.jumlahBayar,
    required super.tanggalBayar,
    required super.metodeBayar,
    required super.buktiBayar,
    super.mahasiswa,
    super.tagihan,
  });

  factory PembayaranModel.fromJson(Map<String, dynamic> json) {
    return PembayaranModel(
      pembayaranId: json['pembayaran_id'] as int,
      tagihanId: json['tagihan_id'] as int,
      mahasiswaId: json['mahasiswa_id'] as int,
      jumlahBayar: (json['jumlah_bayar'] as num).toDouble(),
      tanggalBayar: json['tanggal_bayar'] as String,
      metodeBayar: json['metode_bayar'] as String,
      buktiBayar: json['bukti_bayar'] as String,
      mahasiswa: json['mahasiswa'] != null
          ? MahasiswaModel.fromJson(json['mahasiswa'] as Map<String, dynamic>) as Mahasiswa
          : null,
      tagihan: json['tagihan'] != null
          ? TagihanModel.fromJson(json['tagihan'] as Map<String, dynamic>) as Tagihan
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pembayaran_id': pembayaranId,
      'tagihan_id': tagihanId,
      'mahasiswa_id': mahasiswaId,
      'jumlah_bayar': jumlahBayar,
      'tanggal_bayar': tanggalBayar,
      'metode_bayar': metodeBayar,
      'bukti_bayar': buktiBayar,
      'mahasiswa': (mahasiswa as MahasiswaModel?)?.toJson(),
      'tagihan': (tagihan as TagihanModel?)?.toJson(),
    };
  }
}
