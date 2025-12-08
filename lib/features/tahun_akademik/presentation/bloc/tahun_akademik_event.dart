part of 'tahun_akademik_bloc.dart';

abstract class TahunAkademikEvent extends Equatable {
  const TahunAkademikEvent();

  @override
  List<Object?> get props => [];
}

class LoadTahunAkademikList extends TahunAkademikEvent {}

class GetActiveTahunAkademik extends TahunAkademikEvent {
  const GetActiveTahunAkademik();
}

class CreateTahunAkademik extends TahunAkademikEvent {
  final String kodeTahun;
  final String namaTahun;
  final String semester;
  final bool isKrsOpen;
  final bool isPenilaianOpen;

  const CreateTahunAkademik({
    required this.kodeTahun,
    required this.namaTahun,
    required this.semester,
    required this.isKrsOpen,
    required this.isPenilaianOpen,
  });

  @override
  List<Object?> get props =>
      [kodeTahun, namaTahun, semester, isKrsOpen, isPenilaianOpen];
}

class UpdateTahunAkademik extends TahunAkademikEvent {
  final int id;
  final String kodeTahun;
  final String namaTahun;
  final String semester;
  final bool isKrsOpen;
  final bool isPenilaianOpen;

  const UpdateTahunAkademik({
    required this.id,
    required this.kodeTahun,
    required this.namaTahun,
    required this.semester,
    required this.isKrsOpen,
    required this.isPenilaianOpen,
  });

  @override
  List<Object?> get props =>
      [id, kodeTahun, namaTahun, semester, isKrsOpen, isPenilaianOpen];
}

class DeleteTahunAkademik extends TahunAkademikEvent {
  final int id;

  const DeleteTahunAkademik(this.id);

  @override
  List<Object?> get props => [id];
}
