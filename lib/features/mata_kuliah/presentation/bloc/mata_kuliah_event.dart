part of 'mata_kuliah_bloc.dart';

abstract class MataKuliahEvent extends Equatable {
  const MataKuliahEvent();

  @override
  List<Object?> get props => [];
}

class LoadMataKuliahList extends MataKuliahEvent {
  final String? query;

  const LoadMataKuliahList({this.query});

  @override
  List<Object?> get props => [query];
}

class LoadKurikulumOptions extends MataKuliahEvent {}

class CreateMataKuliah extends MataKuliahEvent {
  final int kurikulumId;
  final String kodeMk;
  final String namaMk;
  final int sks;
  final int semesterWajib;
  final String tipeMk;
  final String? deskripsi;

  const CreateMataKuliah({
    required this.kurikulumId,
    required this.kodeMk,
    required this.namaMk,
    required this.sks,
    required this.semesterWajib,
    required this.tipeMk,
    this.deskripsi,
  });

  @override
  List<Object?> get props =>
      [kurikulumId, kodeMk, namaMk, sks, semesterWajib, tipeMk, deskripsi];
}

class UpdateMataKuliah extends MataKuliahEvent {
  final int id;
  final int kurikulumId;
  final String kodeMk;
  final String namaMk;
  final int sks;
  final int semesterWajib;
  final String tipeMk;
  final String? deskripsi;

  const UpdateMataKuliah({
    required this.id,
    required this.kurikulumId,
    required this.kodeMk,
    required this.namaMk,
    required this.sks,
    required this.semesterWajib,
    required this.tipeMk,
    this.deskripsi,
  });

  @override
  List<Object?> get props => [
        id,
        kurikulumId,
        kodeMk,
        namaMk,
        sks,
        semesterWajib,
        tipeMk,
        deskripsi,
      ];
}

class DeleteMataKuliah extends MataKuliahEvent {
  final int id;

  const DeleteMataKuliah(this.id);

  @override
  List<Object?> get props => [id];
}
