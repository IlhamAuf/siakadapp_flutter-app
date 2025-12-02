import 'package:equatable/equatable.dart';
import '../../../../features/dosen/domain/entities/dosen.dart';
import '../../../../features/mata_kuliah/domain/entities/mata_kuliah.dart';

class Kelas extends Equatable {
  final int kelasId;
  final int matakuliahId;
  final int tahunAkademikId;
  final int dosenId;
  final String namaKelas;
  final String kodeKelas;
  final int kuota;
  final MataKuliah? mataKuliah;
  final Dosen? dosen;

  const Kelas({
    required this.kelasId,
    required this.matakuliahId,
    required this.tahunAkademikId,
    required this.dosenId,
    required this.namaKelas,
    required this.kodeKelas,
    required this.kuota,
    this.mataKuliah,
    this.dosen,
  });

  @override
  List<Object?> get props => [
        kelasId,
        matakuliahId,
        tahunAkademikId,
        dosenId,
        namaKelas,
        kodeKelas,
        kuota,
        mataKuliah,
        dosen,
      ];
}
