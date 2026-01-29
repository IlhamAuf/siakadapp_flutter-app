import 'package:equatable/equatable.dart';
import '../../domain/entities/kelas.dart';

abstract class KelasEvent extends Equatable {
  const KelasEvent();

  @override
  List<Object> get props => [];
}

class GetKelasEvent extends KelasEvent {}

class CreateKelasEvent extends KelasEvent {
  final Kelas kelas;

  const CreateKelasEvent(this.kelas);

  @override
  List<Object> get props => [kelas];
}

class UpdateKelasEvent extends KelasEvent {
  final Kelas kelas;

  const UpdateKelasEvent(this.kelas);

  @override
  List<Object> get props => [kelas];
}

class DeleteKelasEvent extends KelasEvent {
  final int id;

  const DeleteKelasEvent(this.id);

  @override
  List<Object> get props => [id];
}

class GetJadwalByKelasEvent extends KelasEvent {
  final int kelasId;

  const GetJadwalByKelasEvent(this.kelasId);

  @override
  List<Object> get props => [kelasId];
}
