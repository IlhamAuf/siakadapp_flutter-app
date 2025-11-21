part of 'fakultas_bloc.dart';

abstract class FakultasEvent extends Equatable {
  const FakultasEvent();

  @override
  List<Object?> get props => [];
}

class LoadFakultasList extends FakultasEvent {}

class CreateFakultas extends FakultasEvent {
  final String kodeFakultas;
  final String namaFakultas;

  const CreateFakultas({
    required this.kodeFakultas,
    required this.namaFakultas,
  });

  @override
  List<Object?> get props => [kodeFakultas, namaFakultas];
}

class UpdateFakultas extends FakultasEvent {
  final int id;
  final String kodeFakultas;
  final String namaFakultas;

  const UpdateFakultas({
    required this.id,
    required this.kodeFakultas,
    required this.namaFakultas,
  });

  @override
  List<Object?> get props => [id, kodeFakultas, namaFakultas];
}

class DeleteFakultas extends FakultasEvent {
  final int id;

  const DeleteFakultas(this.id);

  @override
  List<Object?> get props => [id];
}
