part of 'dosen_mahasiswa_bloc.dart';

abstract class DosenMahasiswaEvent extends Equatable {
  const DosenMahasiswaEvent();

  @override
  List<Object?> get props => [];
}

class LoadMahasiswaBimbingan extends DosenMahasiswaEvent {
  const LoadMahasiswaBimbingan();
}

class RefreshMahasiswaBimbingan extends DosenMahasiswaEvent {
  const RefreshMahasiswaBimbingan();
}
