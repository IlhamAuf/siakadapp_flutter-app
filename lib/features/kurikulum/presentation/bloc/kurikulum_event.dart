part of 'kurikulum_bloc.dart';

abstract class KurikulumEvent extends Equatable {
  const KurikulumEvent();

  @override
  List<Object?> get props => [];
}

class LoadKurikulumList extends KurikulumEvent {}

class LoadProdiList extends KurikulumEvent {}

class CreateKurikulum extends KurikulumEvent {
  final int prodiId;
  final String kodeKurikulum;
  final String namaKurikulum;
  final int tahunMulai;
  final bool statusKurikulum;

  const CreateKurikulum({
    required this.prodiId,
    required this.kodeKurikulum,
    required this.namaKurikulum,
    required this.tahunMulai,
    required this.statusKurikulum,
  });

  @override
  List<Object?> get props =>
      [prodiId, kodeKurikulum, namaKurikulum, tahunMulai, statusKurikulum];
}

class UpdateKurikulum extends KurikulumEvent {
  final int id;
  final int prodiId;
  final String kodeKurikulum;
  final String namaKurikulum;
  final int tahunMulai;
  final bool statusKurikulum;

  const UpdateKurikulum({
    required this.id,
    required this.prodiId,
    required this.kodeKurikulum,
    required this.namaKurikulum,
    required this.tahunMulai,
    required this.statusKurikulum,
  });

  @override
  List<Object?> get props => [
        id,
        prodiId,
        kodeKurikulum,
        namaKurikulum,
        tahunMulai,
        statusKurikulum,
      ];
}

class DeleteKurikulum extends KurikulumEvent {
  final int id;

  const DeleteKurikulum(this.id);

  @override
  List<Object?> get props => [id];
}
