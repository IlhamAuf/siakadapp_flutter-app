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
  final String statusKrs;
  final String statusPenilaian;

  const CreateTahunAkademik({
    required this.kodeTahun,
    required this.namaTahun,
    required this.semester,
    required this.statusKrs,
    required this.statusPenilaian,
  });

  @override
  List<Object?> get props =>
      [kodeTahun, namaTahun, semester, statusKrs, statusPenilaian];
}

class UpdateTahunAkademik extends TahunAkademikEvent {
  final int id;
  final String kodeTahun;
  final String namaTahun;
  final String semester;
  final String statusKrs;
  final String statusPenilaian;

  const UpdateTahunAkademik({
    required this.id,
    required this.kodeTahun,
    required this.namaTahun,
    required this.semester,
    required this.statusKrs,
    required this.statusPenilaian,
  });

  @override
  List<Object?> get props =>
      [id, kodeTahun, namaTahun, semester, statusKrs, statusPenilaian];
}

class DeleteTahunAkademik extends TahunAkademikEvent {
  final int id;

  const DeleteTahunAkademik(this.id);

  @override
  List<Object?> get props => [id];
}
