import 'package:equatable/equatable.dart';
import '../../domain/entities/kelas.dart';
import '../../../jadwal/data/models/jadwal_model.dart';

abstract class KelasState extends Equatable {
  const KelasState();
  
  @override
  List<Object> get props => [];
}

class KelasInitial extends KelasState {}

class KelasLoading extends KelasState {}

class KelasLoaded extends KelasState {
  final List<Kelas> kelasList;

  const KelasLoaded(this.kelasList);

  @override
  List<Object> get props => [kelasList];
}

class KelasOperationSuccess extends KelasState {
  final String message;

  const KelasOperationSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class KelasError extends KelasState {
  final String message;

  const KelasError(this.message);

  @override
  List<Object> get props => [message];
}

class KelasJadwalLoading extends KelasState {
  final int kelasId;

  const KelasJadwalLoading(this.kelasId);

  @override
  List<Object> get props => [kelasId];
}

class KelasJadwalLoaded extends KelasState {
  final int kelasId;
  final List<JadwalModel> jadwalList;

  const KelasJadwalLoaded(this.kelasId, this.jadwalList);

  @override
  List<Object> get props => [kelasId, jadwalList];
}
