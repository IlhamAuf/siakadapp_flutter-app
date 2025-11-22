import 'package:equatable/equatable.dart';
import '../../domain/entities/krs.dart';

abstract class KrsEvent extends Equatable {
  const KrsEvent();

  @override
  List<Object> get props => [];
}

class GetKrsList extends KrsEvent {}

class LoadKrsForm extends KrsEvent {}

class CreateKrsEvent extends KrsEvent {
  final Krs krs;

  const CreateKrsEvent(this.krs);

  @override
  List<Object> get props => [krs];
}

class ApproveKrsEvent extends KrsEvent {
  final int id;
  final String statusPersetujuan;
  final bool disetujuiOlehDosenPa;

  const ApproveKrsEvent(this.id, this.statusPersetujuan, this.disetujuiOlehDosenPa);

  @override
  List<Object> get props => [id, statusPersetujuan, disetujuiOlehDosenPa];
}

class DeleteKrsEvent extends KrsEvent {
  final int id;

  const DeleteKrsEvent(this.id);

  @override
  List<Object> get props => [id];
}
