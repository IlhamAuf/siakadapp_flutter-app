import 'package:equatable/equatable.dart';

abstract class AdminEvent extends Equatable {
  const AdminEvent();

  @override
  List<Object?> get props => [];
}

// ========== JADWAL EVENTS ==========

class LoadAllJadwal extends AdminEvent {
  final int? tahunAkademikId;
  final String? hari;

  const LoadAllJadwal({this.tahunAkademikId, this.hari});

  @override
  List<Object?> get props => [tahunAkademikId, hari];
}

class LoadJadwalByKelas extends AdminEvent {
  final int kelasId;

  const LoadJadwalByKelas(this.kelasId);

  @override
  List<Object?> get props => [kelasId];
}

class CreateJadwal extends AdminEvent {
  final int kelasId;
  final String hari;
  final String jamMulai;
  final String jamSelesai;
  final String ruangan;

  const CreateJadwal({
    required this.kelasId,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.ruangan,
  });

  @override
  List<Object> get props => [kelasId, hari, jamMulai, jamSelesai, ruangan];
}

class UpdateJadwal extends AdminEvent {
  final int jadwalId;
  final int kelasId;
  final String hari;
  final String jamMulai;
  final String jamSelesai;
  final String ruangan;

  const UpdateJadwal({
    required this.jadwalId,
    required this.kelasId,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.ruangan,
  });

  @override
  List<Object> get props => [jadwalId, kelasId, hari, jamMulai, jamSelesai, ruangan];
}

class DeleteJadwal extends AdminEvent {
  final int jadwalId;
  final int kelasId;

  const DeleteJadwal(this.jadwalId, this.kelasId);

  @override
  List<Object> get props => [jadwalId, kelasId];
}

// ========== PERTEMUAN EVENTS ==========

class LoadPertemuanList extends AdminEvent {
  final int? kelasId;
  final int? tahunAkademikId;

  const LoadPertemuanList({this.kelasId, this.tahunAkademikId});

  @override
  List<Object?> get props => [kelasId, tahunAkademikId];
}

class LoadPertemuanDetail extends AdminEvent {
  final int pertemuanId;

  const LoadPertemuanDetail(this.pertemuanId);

  @override
  List<Object> get props => [pertemuanId];
}

class UpdatePertemuan extends AdminEvent {
  final int pertemuanId;
  final String topikMateri;
  final String? catatanDosen;

  const UpdatePertemuan({
    required this.pertemuanId,
    required this.topikMateri,
    this.catatanDosen,
  });

  @override
  List<Object?> get props => [pertemuanId, topikMateri, catatanDosen];
}

class RestartPertemuan extends AdminEvent {
  final int pertemuanId;

  const RestartPertemuan(this.pertemuanId);

  @override
  List<Object> get props => [pertemuanId];
}

class CancelPertemuan extends AdminEvent {
  final int pertemuanId;

  const CancelPertemuan(this.pertemuanId);

  @override
  List<Object> get props => [pertemuanId];
}
