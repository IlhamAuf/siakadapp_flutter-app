part of 'dosen_bloc.dart';

abstract class DosenEvent extends Equatable {
  const DosenEvent();

  @override
  List<Object?> get props => [];
}

class LoadDosenList extends DosenEvent {
  final String? query;

  const LoadDosenList({this.query});

  @override
  List<Object?> get props => [query];
}

class LoadProdiList extends DosenEvent {}

class CreateDosen extends DosenEvent {
  final int prodiId;
  final String nidn;
  final String namaDosen;
  final String email;
  final String noTelp;

  const CreateDosen({
    required this.prodiId,
    required this.nidn,
    required this.namaDosen,
    required this.email,
    required this.noTelp,
  });

  @override
  List<Object?> get props => [prodiId, nidn, namaDosen, email, noTelp];
}

class UpdateDosen extends DosenEvent {
  final int id;
  final int prodiId;
  final String nidn;
  final String namaDosen;
  final String email;
  final String noTelp;

  const UpdateDosen({
    required this.id,
    required this.prodiId,
    required this.nidn,
    required this.namaDosen,
    required this.email,
    required this.noTelp,
  });

  @override
  List<Object?> get props => [id, prodiId, nidn, namaDosen, email, noTelp];
}

class DeleteDosen extends DosenEvent {
  final int id;

  const DeleteDosen(this.id);

  @override
  List<Object?> get props => [id];
}
