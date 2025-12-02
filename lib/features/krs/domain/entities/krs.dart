import 'package:equatable/equatable.dart';
import '../../../../features/kelas/domain/entities/kelas.dart';
import '../../../../features/mahasiswa/domain/entities/mahasiswa.dart';
import '../../../../features/mata_kuliah/domain/entities/mata_kuliah.dart';
import '../../../../features/tahun_akademik/domain/entities/tahun_akademik.dart';

class Krs extends Equatable {
  final int krsId;
  final int mahasiswaId;
  final int kelasId;
  final int tahunAkademikId;
  final String statusPersetujuan;
  final bool disetujuiOlehDosenPa;
  final String? catatan;
  final String? waktuPengambilan;
  final Mahasiswa? mahasiswa;
  final Kelas? kelas;
  final TahunAkademik? tahunAkademik;
  final MataKuliah? mataKuliah;

  const Krs({
    required this.krsId,
    required this.mahasiswaId,
    required this.kelasId,
    required this.tahunAkademikId,
    required this.statusPersetujuan,
    required this.disetujuiOlehDosenPa,
    this.catatan,
    this.waktuPengambilan,
    this.mahasiswa,
    this.kelas,
    this.tahunAkademik,
    this.mataKuliah,
  });

  @override
  List<Object?> get props => [
        krsId,
        mahasiswaId,
        kelasId,
        tahunAkademikId,
        statusPersetujuan,
        disetujuiOlehDosenPa,
        catatan,
        waktuPengambilan,
        mahasiswa,
        kelas,
        tahunAkademik,
        mataKuliah,
      ];
}
