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
  final int ruanganId;
  final String ruangan;

  const CreateJadwal({
    required this.kelasId,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.ruanganId,
    required this.ruangan,
  });

  @override
  List<Object> get props => [kelasId, hari, jamMulai, jamSelesai, ruanganId, ruangan];
}

class UpdateJadwal extends AdminEvent {
  final int jadwalId;
  final int kelasId;
  final String hari;
  final String jamMulai;
  final String jamSelesai;
  final int ruanganId;
  final String ruangan;

  const UpdateJadwal({
    required this.jadwalId,
    required this.kelasId,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.ruanganId,
    required this.ruangan,
  });

  @override
  List<Object> get props => [jadwalId, kelasId, hari, jamMulai, jamSelesai, ruanganId, ruangan];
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

class CreatePertemuan extends AdminEvent {
  final int kelasId;
  final int? tahunAkademikId;
  final int pertemuanKe;
  final String tanggalPertemuan;
  final String? waktuMulai;
  final String? waktuSelesai;
  final String? jamMulai;
  final String? jamSelesai;
  final int? ruanganId;
  final String? status;
  final String? topikMateri;
  final String? catatanDosen;

  const CreatePertemuan({
    required this.kelasId,
    this.tahunAkademikId,
    required this.pertemuanKe,
    required this.tanggalPertemuan,
    this.waktuMulai,
    this.waktuSelesai,
    this.jamMulai,
    this.jamSelesai,
    this.ruanganId,
    this.status,
    this.topikMateri,
    this.catatanDosen,
  });

  @override
  List<Object?> get props => [
        kelasId,
        tahunAkademikId,
        pertemuanKe,
        tanggalPertemuan,
        waktuMulai,
        waktuSelesai,
        jamMulai,
        jamSelesai,
        ruanganId,
        status,
        topikMateri,
        catatanDosen
      ];
}

class GeneratePertemuanBulk extends AdminEvent {
  final int kelasId;
  final int tahunAkademikId;
  final int dariPertemuan;
  final int sampaiPertemuan;
  final String tanggalMulai;
  final String waktuMulai;
  final String waktuSelesai;
  final int ruanganId;

  const GeneratePertemuanBulk({
    required this.kelasId,
    required this.tahunAkademikId,
    required this.dariPertemuan,
    required this.sampaiPertemuan,
    required this.tanggalMulai,
    required this.waktuMulai,
    required this.waktuSelesai,
    required this.ruanganId,
  });

  @override
  List<Object> get props => [kelasId, tahunAkademikId, dariPertemuan, sampaiPertemuan, tanggalMulai, waktuMulai, waktuSelesai, ruanganId];
}

class UpdatePertemuan extends AdminEvent {
  final int pertemuanId;
  final int? pertemuanKe;
  final String? tanggalPertemuan;
  final String? status;
  final String? topikMateri;
  final String? catatanDosen;
  final int? ruanganId;
  final String? jamMulai;
  final String? jamSelesai;

  const UpdatePertemuan({
    required this.pertemuanId,
    this.pertemuanKe,
    this.tanggalPertemuan,
    this.status,
    this.topikMateri,
    this.catatanDosen,
    this.ruanganId,
    this.jamMulai,
    this.jamSelesai,
  });

  @override
  List<Object?> get props => [
        pertemuanId,
        pertemuanKe,
        tanggalPertemuan,
        status,
        topikMateri,
        catatanDosen,
        ruanganId,
        jamMulai,
        jamSelesai,
      ];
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

// ========== RUANGAN EVENTS ==========

class LoadAvailableRuangan extends AdminEvent {
  const LoadAvailableRuangan();
}

class LoadAllRuangan extends AdminEvent {
  final bool? activeOnly;

  const LoadAllRuangan({this.activeOnly});

  @override
  List<Object?> get props => [activeOnly];
}

class CreateRuangan extends AdminEvent {
  final String kodeRuangan;
  final String namaRuangan;
  final int? kapasitas;
  final String? gedung;
  final int? lantai;
  final String? fasilitas;

  const CreateRuangan({
    required this.kodeRuangan,
    required this.namaRuangan,
    this.kapasitas,
    this.gedung,
    this.lantai,
    this.fasilitas,
  });

  @override
  List<Object?> get props => [kodeRuangan, namaRuangan, kapasitas, gedung, lantai, fasilitas];
}

class UpdateRuangan extends AdminEvent {
  final int ruanganId;
  final String? namaRuangan;
  final int? kapasitas;
  final String? gedung;
  final int? lantai;
  final String? fasilitas;
  final bool? isActive;

  const UpdateRuangan({
    required this.ruanganId,
    this.namaRuangan,
    this.kapasitas,
    this.gedung,
    this.lantai,
    this.fasilitas,
    this.isActive,
  });

  @override
  List<Object?> get props => [ruanganId, namaRuangan, kapasitas, gedung, lantai, fasilitas, isActive];
}

class DeleteRuangan extends AdminEvent {
  final int ruanganId;

  const DeleteRuangan(this.ruanganId);

  @override
  List<Object> get props => [ruanganId];
}
