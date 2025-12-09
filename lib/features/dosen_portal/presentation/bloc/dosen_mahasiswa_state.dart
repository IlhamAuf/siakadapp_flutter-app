part of 'dosen_mahasiswa_bloc.dart';

abstract class DosenMahasiswaState extends Equatable {
  const DosenMahasiswaState();

  @override
  List<Object?> get props => [];
}

class DosenMahasiswaInitial extends DosenMahasiswaState {}

class DosenMahasiswaLoading extends DosenMahasiswaState {}

class DosenMahasiswaLoaded extends DosenMahasiswaState {
  final List<Mahasiswa> mahasiswa;

  const DosenMahasiswaLoaded(this.mahasiswa);

  @override
  List<Object?> get props => [mahasiswa];
}

class DosenMahasiswaRefreshing extends DosenMahasiswaState {
  final List<Mahasiswa> mahasiswa;

  const DosenMahasiswaRefreshing(this.mahasiswa);

  @override
  List<Object?> get props => [mahasiswa];
}

class DosenMahasiswaError extends DosenMahasiswaState {
  final String message;

  const DosenMahasiswaError(this.message);

  @override
  List<Object?> get props => [message];
}
