import 'package:equatable/equatable.dart';

class TahunAkademik extends Equatable {
  final int tahunAkademikId;
  final String kodeTahun;
  final String namaTahun;
  final String semester;
  final bool isKrsOpen;
  final bool isPenilaianOpen;

  const TahunAkademik({
    required this.tahunAkademikId,
    required this.kodeTahun,
    required this.namaTahun,
    required this.semester,
    required this.isKrsOpen,
    required this.isPenilaianOpen,
  });

  @override
  List<Object?> get props => [
        tahunAkademikId,
        kodeTahun,
        namaTahun,
        semester,
        isKrsOpen,
        isPenilaianOpen,
      ];
}
