import '../../../../features/dosen/data/models/dosen_model.dart';
import '../../../../features/dosen/domain/entities/dosen.dart';
import '../../../../features/mata_kuliah/data/models/mata_kuliah_model.dart';
import '../../../../features/mata_kuliah/domain/entities/mata_kuliah.dart';
import '../../domain/entities/kelas.dart';

class KelasModel extends Kelas {
  const KelasModel({
    required super.kelasId,
    required super.matakuliahId,
    required super.tahunAkademikId,
    required super.dosenId,
    required super.namaKelas,
    required super.kodeKelas,
    required super.kuota,
    super.mataKuliah,
    super.dosen,
  });

  factory KelasModel.fromJson(Map<String, dynamic> json) {
    return KelasModel(
      kelasId: json['kelas_id'] as int,
      matakuliahId: json['matakuliah_id'] as int,
      tahunAkademikId: json['tahun_akademik_id'] as int,
      dosenId: json['dosen_id'] as int,
      namaKelas: (json['nama_kelas'] as String?) ?? '-',
      kodeKelas: (json['kode_kelas'] as String?) ?? (json['nama_kelas'] as String?) ?? '-',
      kuota: json['kuota'] as int,
      mataKuliah: json['mata_kuliah'] != null
          ? () {
              try {
                return MataKuliahModel.fromJson(json['mata_kuliah'] as Map<String, dynamic>).toEntity();
              } catch (e) {
                print('DEBUG: ERROR parsing mata_kuliah: $e');
                return null;
              }
            }()
          : null,
      dosen: json['dosen'] != null 
          ? () {
              try {
                return DosenModel.fromJson(json['dosen'] as Map<String, dynamic>).toEntity();
              } catch (e) {
                print('DEBUG: ERROR parsing dosen: $e');
                return null;
              }
            }()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kelas_id': kelasId,
      'matakuliah_id': matakuliahId,
      'tahun_akademik_id': tahunAkademikId,
      'dosen_id': dosenId,
      'nama_kelas': namaKelas,
      'kode_kelas': kodeKelas,
      'kuota': kuota,
      'mata_kuliah': (mataKuliah as MataKuliahModel?)?.toJson(),
      'dosen': (dosen as DosenModel?)?.toJson(),
    };
  }

  Kelas toEntity() {
    return Kelas(
      kelasId: kelasId,
      matakuliahId: matakuliahId,
      tahunAkademikId: tahunAkademikId,
      dosenId: dosenId,
      namaKelas: namaKelas,
      kodeKelas: kodeKelas,
      kuota: kuota,
      mataKuliah: mataKuliah,
      dosen: dosen,
    );
  }

  KelasModel copyWith({
    int? kelasId,
    int? matakuliahId,
    int? tahunAkademikId,
    int? dosenId,
    String? namaKelas,
    String? kodeKelas,
    int? kuota,
    MataKuliah? mataKuliah,
    Dosen? dosen,
  }) {
    return KelasModel(
      kelasId: kelasId ?? this.kelasId,
      matakuliahId: matakuliahId ?? this.matakuliahId,
      tahunAkademikId: tahunAkademikId ?? this.tahunAkademikId,
      dosenId: dosenId ?? this.dosenId,
      namaKelas: namaKelas ?? this.namaKelas,
      kodeKelas: kodeKelas ?? this.kodeKelas,
      kuota: kuota ?? this.kuota,
      mataKuliah: mataKuliah ?? this.mataKuliah,
      dosen: dosen ?? this.dosen,
    );
  }
}
