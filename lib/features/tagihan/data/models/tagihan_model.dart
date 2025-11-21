import '../../../../features/mahasiswa/data/models/mahasiswa_model.dart';
import '../../../../features/mahasiswa/domain/entities/mahasiswa.dart';
import '../../../../features/tahun_akademik/data/models/tahun_akademik_model.dart';
import '../../../../features/tahun_akademik/domain/entities/tahun_akademik.dart';
import '../../domain/entities/tagihan.dart';

class TagihanModel extends Tagihan {
  const TagihanModel({
    required super.tagihanId,
    required super.mahasiswaId,
    required super.tahunAkademikId,
    required super.jumlahTagihan,
    required super.deskripsi,
    required super.tanggalTerbit,
    required super.tanggalJatuhTempo,
    required super.statusPembayaran,
    super.mahasiswa,
    super.tahunAkademik,
  });

  factory TagihanModel.fromJson(Map<String, dynamic> json) {
    return TagihanModel(
      tagihanId: json['tagihan_id'] as int,
      mahasiswaId: json['mahasiswa_id'] as int,
      tahunAkademikId: json['tahun_akademik_id'] as int,
      jumlahTagihan: (json['jumlah_tagihan'] as num).toDouble(),
      deskripsi: json['deskripsi'] as String,
      tanggalTerbit: json['tanggal_terbit'] as String,
      tanggalJatuhTempo: json['tanggal_jatuh_tempo'] as String,
      statusPembayaran: json['status_pembayaran'] as String,
      mahasiswa: json['mahasiswa'] != null
          ? MahasiswaModel.fromJson(json['mahasiswa'] as Map<String, dynamic>) as Mahasiswa
          : null,
      tahunAkademik: json['tahun_akademik'] != null
          ? TahunAkademikModel.fromJson(json['tahun_akademik'] as Map<String, dynamic>) as TahunAkademik
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tagihan_id': tagihanId,
      'mahasiswa_id': mahasiswaId,
      'tahun_akademik_id': tahunAkademikId,
      'jumlah_tagihan': jumlahTagihan,
      'deskripsi': deskripsi,
      'tanggal_terbit': tanggalTerbit,
      'tanggal_jatuh_tempo': tanggalJatuhTempo,
      'status_pembayaran': statusPembayaran,
      'mahasiswa': (mahasiswa as MahasiswaModel?)?.toJson(),
      'tahun_akademik': (tahunAkademik as TahunAkademikModel?)?.toJson(),
    };
  }
}
