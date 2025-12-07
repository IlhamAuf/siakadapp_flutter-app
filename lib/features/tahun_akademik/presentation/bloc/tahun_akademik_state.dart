part of 'tahun_akademik_bloc.dart';

abstract class TahunAkademikState extends Equatable {
  const TahunAkademikState();

  @override
  List<Object?> get props => [];
}

class TahunAkademikInitial extends TahunAkademikState {}

class TahunAkademikLoading extends TahunAkademikState {}

class TahunAkademikLoaded extends TahunAkademikState {
  final List<TahunAkademikModel> tahunAkademikList;

  const TahunAkademikLoaded(this.tahunAkademikList);

  @override
  List<Object?> get props => [tahunAkademikList];
}

class ActiveTahunAkademikLoaded extends TahunAkademikState {
  final TahunAkademikModel tahunAkademik;

  const ActiveTahunAkademikLoaded(this.tahunAkademik);

  @override
  List<Object?> get props => [tahunAkademik];
}

class TahunAkademikOperationSuccess extends TahunAkademikState {
  final String message;

  const TahunAkademikOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class TahunAkademikError extends TahunAkademikState {
  final String message;

  const TahunAkademikError(this.message);

  @override
  List<Object?> get props => [message];
}
