import 'package:equatable/equatable.dart';

class TahunAkademik extends Equatable {
  final int tahunAkademikId;
  final String kodeTahun;
  final String namaTahun;
  final String semester;
  final String statusKrs;
  final String statusPenilaian;

  const TahunAkademik({
    required this.tahunAkademikId,
    required this.kodeTahun,
    required this.namaTahun,
    required this.semester,
    required this.statusKrs,
    required this.statusPenilaian,
  });

  @override
  List<Object?> get props => [
        tahunAkademikId,
        kodeTahun,
        namaTahun,
        semester,
        statusKrs,
        statusPenilaian,
      ];
}
