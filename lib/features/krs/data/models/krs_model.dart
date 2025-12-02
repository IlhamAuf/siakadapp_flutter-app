import '../../../../features/kelas/data/models/kelas_model.dart';
import '../../../../features/kelas/domain/entities/kelas.dart';
import '../../../../features/mahasiswa/data/models/mahasiswa_model.dart';
import '../../../../features/mahasiswa/domain/entities/mahasiswa.dart';
import '../../../../features/mata_kuliah/data/models/mata_kuliah_model.dart';
import '../../../../features/mata_kuliah/domain/entities/mata_kuliah.dart';
import '../../../../features/tahun_akademik/data/models/tahun_akademik_model.dart';
import '../../../../features/tahun_akademik/domain/entities/tahun_akademik.dart';
import '../../domain/entities/krs.dart';

class KrsModel extends Krs {
  const KrsModel({
    required super.krsId,
    required super.mahasiswaId,
    required super.kelasId,
    required super.tahunAkademikId,
    required super.statusPersetujuan,
    required super.disetujuiOlehDosenPa,
    super.catatan,
    super.waktuPengambilan,
    super.mahasiswa,
    super.kelas,
    super.tahunAkademik,
    super.mataKuliah,
  });

  factory KrsModel.fromJson(Map<String, dynamic> json) {
    // Debug print
    // print('KrsModel decoding: ${json['krs_id']}');
    // if (json['mahasiswa'] == null) print('Mahasiswa is null for KRS ${json['krs_id']}');
    // if (json['kelas'] == null) print('Kelas is null for KRS ${json['krs_id']}');
    
    return KrsModel(
      krsId: json['krs_id'] as int,
      mahasiswaId: json['mahasiswa_id'] as int,
      kelasId: json['kelas_id'] as int,
      tahunAkademikId: json['tahun_akademik_id'] as int,
      statusPersetujuan: (json['status_persetujuan'] as String?) ?? 'Pending',
      disetujuiOlehDosenPa: (json['disetujui_oleh_dosen_pa'] as bool?) ?? false,
      catatan: json['catatan'] as String?,
      waktuPengambilan: json['waktu_pengambilan'] as String?,
      mahasiswa: json['mahasiswa'] != null
          ? () {
              try {
                return MahasiswaModel.fromJson(json['mahasiswa'] as Map<String, dynamic>) as Mahasiswa;
              } catch (e) {
                print('Error parsing Mahasiswa: $e');
                return null;
              }
            }()
          : null,
      kelas: json['kelas'] != null 
          ? () {
              try {
                return KelasModel.fromJson(json['kelas'] as Map<String, dynamic>).toEntity();
              } catch (e) {
                print('Error parsing Kelas: $e');
                return null;
              }
            }()
          : null,
      tahunAkademik: json['tahun_akademik'] != null
          ? () {
              try {
                return TahunAkademikModel.fromJson(json['tahun_akademik'] as Map<String, dynamic>) as TahunAkademik;
              } catch (e) {
                print('Error parsing TahunAkademik: $e');
                return null;
              }
            }()
          : null,
      mataKuliah: json['mata_kuliah'] != null
          ? () {
              try {
                return MataKuliahModel.fromJson(json['mata_kuliah'] as Map<String, dynamic>) as MataKuliah;
              } catch (e) {
                print('Error parsing MataKuliah: $e');
                return null;
              }
            }()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'krs_id': krsId,
      'mahasiswa_id': mahasiswaId,
      'kelas_id': kelasId,
      'tahun_akademik_id': tahunAkademikId,
      'status_persetujuan': statusPersetujuan,
      'disetujui_oleh_dosen_pa': disetujuiOlehDosenPa,
      'catatan': catatan,
      'waktu_pengambilan': waktuPengambilan,
      'mahasiswa': (mahasiswa as MahasiswaModel?)?.toJson(),
      'kelas': (kelas as KelasModel?)?.toJson(),
      'tahun_akademik': (tahunAkademik as TahunAkademikModel?)?.toJson(),
      'mata_kuliah': (mataKuliah as MataKuliahModel?)?.toJson(),
    };
  }

  KrsModel copyWith({
    int? krsId,
    int? mahasiswaId,
    int? kelasId,
    int? tahunAkademikId,
    String? statusPersetujuan,
    bool? disetujuiOlehDosenPa,
    String? catatan,
    String? waktuPengambilan,
    Mahasiswa? mahasiswa,
    Kelas? kelas,
    TahunAkademik? tahunAkademik,
    MataKuliah? mataKuliah,
  }) {
    return KrsModel(
      krsId: krsId ?? this.krsId,
      mahasiswaId: mahasiswaId ?? this.mahasiswaId,
      kelasId: kelasId ?? this.kelasId,
      tahunAkademikId: tahunAkademikId ?? this.tahunAkademikId,
      statusPersetujuan: statusPersetujuan ?? this.statusPersetujuan,
      disetujuiOlehDosenPa: disetujuiOlehDosenPa ?? this.disetujuiOlehDosenPa,
      catatan: catatan ?? this.catatan,
      waktuPengambilan: waktuPengambilan ?? this.waktuPengambilan,
      mahasiswa: mahasiswa ?? this.mahasiswa,
      kelas: kelas ?? this.kelas,
      tahunAkademik: tahunAkademik ?? this.tahunAkademik,
      mataKuliah: mataKuliah ?? this.mataKuliah,
    );
  }
}
