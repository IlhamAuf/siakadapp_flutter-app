import 'package:equatable/equatable.dart';
import '../../domain/entities/nilai.dart';

abstract class NilaiEvent extends Equatable {
  const NilaiEvent();

  @override
  List<Object?> get props => [];
}

class LoadNilai extends NilaiEvent {
  final int? tahunAkademikId;

  const LoadNilai({this.tahunAkademikId});

  @override
  List<Object?> get props => [tahunAkademikId];
}

class LoadKHS extends NilaiEvent {
  final int tahunAkademikId;

  const LoadKHS(this.tahunAkademikId);

  @override
  List<Object?> get props => [tahunAkademikId];
}

class LoadTranskrip extends NilaiEvent {
  const LoadTranskrip();
}
