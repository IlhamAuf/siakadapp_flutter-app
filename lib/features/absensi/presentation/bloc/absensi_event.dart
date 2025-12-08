part of 'absensi_bloc.dart';

abstract class AbsensiEvent extends Equatable {
  const AbsensiEvent();

  @override
  List<Object?> get props => [];
}

class LoadAbsensiByKrs extends AbsensiEvent {
  final int krsId;

  const LoadAbsensiByKrs(this.krsId);

  @override
  List<Object?> get props => [krsId];
}

class LoadAbsensiStats extends AbsensiEvent {
  final int? tahunAkademikId;

  const LoadAbsensiStats({this.tahunAkademikId});

  @override
  List<Object?> get props => [tahunAkademikId];
}

class CreateAbsensi extends AbsensiEvent {
  final Absensi absensi;

  const CreateAbsensi(this.absensi);

  @override
  List<Object?> get props => [absensi];
}

class CheckNextMeeting extends AbsensiEvent {
  final int krsId;

  const CheckNextMeeting(this.krsId);

  @override
  List<Object?> get props => [krsId];
}
