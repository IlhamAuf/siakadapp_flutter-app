part of 'program_studi_bloc.dart';

abstract class ProgramStudiEvent extends Equatable {
  const ProgramStudiEvent();

  @override
  List<Object?> get props => [];
}

class LoadProgramStudiList extends ProgramStudiEvent {}

class LoadFakultasOptions extends ProgramStudiEvent {}

class CreateProgramStudi extends ProgramStudiEvent {
  final int fakultasId;
  final String kodeProdi;
  final String namaProdi;
  final String jenjang;

  const CreateProgramStudi({
    required this.fakultasId,
    required this.kodeProdi,
    required this.namaProdi,
    required this.jenjang,
  });

  @override
  List<Object?> get props => [fakultasId, kodeProdi, namaProdi, jenjang];
}

class UpdateProgramStudi extends ProgramStudiEvent {
  final int id;
  final int fakultasId;
  final String kodeProdi;
  final String namaProdi;
  final String jenjang;

  const UpdateProgramStudi({
    required this.id,
    required this.fakultasId,
    required this.kodeProdi,
    required this.namaProdi,
    required this.jenjang,
  });

  @override
  List<Object?> get props => [id, fakultasId, kodeProdi, namaProdi, jenjang];
}

class DeleteProgramStudi extends ProgramStudiEvent {
  final int id;

  const DeleteProgramStudi(this.id);

  @override
  List<Object?> get props => [id];
}
