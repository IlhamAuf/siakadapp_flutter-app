import 'package:equatable/equatable.dart';

class Nilai extends Equatable {
  final int nilaiId;
  final int krsId;
  final String kodeMk;
  final String namaMk;
  final int sks;
  final double? nilaiAngka;
  final String? nilaiHuruf;
  final double? nilaiBobot;
  final String? keterangan;
  final Map<String, dynamic>? tahunAkademik;
  final String? semester;

  const Nilai({
    required this.nilaiId,
    required this.krsId,
    required this.kodeMk,
    required this.namaMk,
    required this.sks,
    this.nilaiAngka,
    this.nilaiHuruf,
    this.nilaiBobot,
    this.keterangan,
    this.tahunAkademik,
    this.semester,
  });

  @override
  List<Object?> get props => [
        nilaiId,
        krsId,
        kodeMk,
        namaMk,
        sks,
        nilaiAngka,
        nilaiHuruf,
        nilaiBobot,
        keterangan,
        tahunAkademik,
        semester,
      ];
}

class KHS extends Equatable {
  final String tahunAkademik;
  final String semester;
  final double ipSemester;
  final int totalSks;
  final List<Nilai> nilaiList;

  const KHS({
    required this.tahunAkademik,
    required this.semester,
    required this.ipSemester,
    required this.totalSks,
    required this.nilaiList,
  });

  @override
  List<Object?> get props => [
        tahunAkademik,
        semester,
        ipSemester,
        totalSks,
        nilaiList,
      ];
}

class Transkrip extends Equatable {
  final double ipk;
  final int totalSksLulus;
  final List<SemesterData> semesterList;

  const Transkrip({
    required this.ipk,
    required this.totalSksLulus,
    required this.semesterList,
  });

  @override
  List<Object?> get props => [ipk, totalSksLulus, semesterList];
}

class SemesterData extends Equatable {
  final String tahunAkademik;
  final String semester;
  final double ipSemester;
  final int sks;
  final List<Nilai> nilaiList;

  const SemesterData({
    required this.tahunAkademik,
    required this.semester,
    required this.ipSemester,
    required this.sks,
    required this.nilaiList,
  });

  @override
  List<Object?> get props => [tahunAkademik, semester, ipSemester, sks, nilaiList];
}
