import 'package:equatable/equatable.dart';

class MataKuliah extends Equatable {
  final int matakuliahId;
  final int kurikulumId;
  final String kodeMk;
  final String namaMk;
  final int sks;
  final int semesterWajib;
  final String tipeMk;
  final String? deskripsi;
  final String? namaKurikulum;

  const MataKuliah({
    required this.matakuliahId,
    required this.kurikulumId,
    required this.kodeMk,
    required this.namaMk,
    required this.sks,
    required this.semesterWajib,
    required this.tipeMk,
    this.deskripsi,
    this.namaKurikulum,
  });

  @override
  List<Object?> get props => [
        matakuliahId,
        kurikulumId,
        kodeMk,
        namaMk,
        sks,
        semesterWajib,
        tipeMk,
        deskripsi,
        namaKurikulum,
      ];
}
