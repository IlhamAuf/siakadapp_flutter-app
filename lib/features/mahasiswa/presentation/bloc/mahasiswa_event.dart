part of 'mahasiswa_bloc.dart';

abstract class MahasiswaEvent extends Equatable {
  const MahasiswaEvent();

  @override
  List<Object?> get props => [];
}

class LoadMahasiswaList extends MahasiswaEvent {
  final int? page;
  final int? perPage;
  final String? query;

  const LoadMahasiswaList({this.page, this.perPage, this.query});

  @override
  List<Object?> get props => [page, perPage, query];
}

class LoadFormData extends MahasiswaEvent {}

class LoadMahasiswaProfile extends MahasiswaEvent {}

class CreateMahasiswa extends MahasiswaEvent {
  final int prodiId;
  final int? dosenPaId;
  final String nim;
  final String namaMahasiswa;
  final int angkatan;
  final String email;
  final String noTelp;
  final String alamat;
  final String statusMahasiswa;

  const CreateMahasiswa({
    required this.prodiId,
    this.dosenPaId,
    required this.nim,
    required this.namaMahasiswa,
    required this.angkatan,
    required this.email,
    required this.noTelp,
    required this.alamat,
    required this.statusMahasiswa,
  });

  @override
  List<Object?> get props => [
        prodiId,
        dosenPaId,
        nim,
        namaMahasiswa,
        angkatan,
        email,
        noTelp,
        alamat,
        statusMahasiswa,
      ];
}

class UpdateMahasiswa extends MahasiswaEvent {
  final int id;
  final int prodiId;
  final int? dosenPaId;
  final String nim;
  final String namaMahasiswa;
  final int angkatan;
  final String email;
  final String noTelp;
  final String alamat;
  final String statusMahasiswa;

  const UpdateMahasiswa({
    required this.id,
    required this.prodiId,
    this.dosenPaId,
    required this.nim,
    required this.namaMahasiswa,
    required this.angkatan,
    required this.email,
    required this.noTelp,
    required this.alamat,
    required this.statusMahasiswa,
  });

  @override
  List<Object?> get props => [
        id,
        prodiId,
        dosenPaId,
        nim,
        namaMahasiswa,
        angkatan,
        email,
        noTelp,
        alamat,
        statusMahasiswa,
      ];
}

class DeleteMahasiswa extends MahasiswaEvent {
  final int id;

  const DeleteMahasiswa(this.id);

  @override
  List<Object?> get props => [id];
}

class UploadProfilePhoto extends MahasiswaEvent {
  final dynamic imageFile; // XFile or File

  const UploadProfilePhoto({required this.imageFile});

  @override
  List<Object?> get props => [imageFile];
}

class UpdateMahasiswaProfile extends MahasiswaEvent {
  final String? email;
  final String? noTelp;
  final String? alamat;
  final String? fotoUrl;

  const UpdateMahasiswaProfile({
    this.email,
    this.noTelp,
    this.alamat,
    this.fotoUrl,
  });

  @override
  List<Object?> get props => [email, noTelp, alamat, fotoUrl];
}
