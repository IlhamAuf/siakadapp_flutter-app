import 'package:equatable/equatable.dart';

class Dosen extends Equatable {
  final int dosenId;
  final int? prodiId;
  final String nidn;
  final String namaDosen;
  final String? email;
  final String? noTelp;
  final String? namaProdi;

  const Dosen({
    required this.dosenId,
    this.prodiId,
    required this.nidn,
    required this.namaDosen,
    this.email,
    this.noTelp,
    this.namaProdi,
  });

  @override
  List<Object?> get props => [
        dosenId,
        prodiId,
        nidn,
        namaDosen,
        email,
        noTelp,
        namaProdi,
      ];
}
