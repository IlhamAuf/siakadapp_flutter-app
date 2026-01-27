import 'package:equatable/equatable.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';

abstract class DosenEvent extends Equatable {
  const DosenEvent();

  @override
  List<Object?> get props => [];
}

class LoadDosenKelas extends DosenEvent {}

class LoadJadwalKelas extends DosenEvent {
  final int kelasId;

  const LoadJadwalKelas(this.kelasId);

  @override
  List<Object?> get props => [kelasId];
}

class LoadTugasKelas extends DosenEvent {
  final int kelasId;

  const LoadTugasKelas(this.kelasId);

  @override
  List<Object?> get props => [kelasId];
}

class LoadSubmissionsTugas extends DosenEvent {
  final int tugasId;

  const LoadSubmissionsTugas(this.tugasId);

  @override
  List<Object?> get props => [tugasId];
}

class GradeSubmissionTugas extends DosenEvent {
  final int submissionId;
  final double nilai;
  final String komentar;
  final int tugasId; // To refresh list

  const GradeSubmissionTugas({
    required this.submissionId,
    required this.nilai,
    required this.komentar,
    required this.tugasId,
  });

  @override
  List<Object?> get props => [submissionId, nilai, komentar, tugasId];
}

class LoadDosenProfile extends DosenEvent {}

class LoadAllKrs extends DosenEvent {}

class ApproveKrs extends DosenEvent {
  final int krsId;
  final bool disetujui;
  final String catatan;

  const ApproveKrs({
    required this.krsId,
    required this.disetujui,
    required this.catatan,
  });

  @override
  List<Object?> get props => [krsId, disetujui, catatan];
}

class CreateJadwal extends DosenEvent {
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

class CreateTugas extends DosenEvent {
  final int kelasId;
  final String judul;
  final String deskripsi;
  final String jenis;
  final String deadline;
  final String fileSoal;
  final int dibuatOleh;

  const CreateTugas({
    required this.kelasId,
    required this.judul,
    required this.deskripsi,
    required this.jenis,
    required this.deadline,
    required this.fileSoal,
    required this.dibuatOleh,
  });

  @override
  List<Object> get props => [kelasId, judul, deskripsi, jenis, deadline, fileSoal, dibuatOleh];
}

// ========== NEW EVENTS v2.0 ==========

// Jadwal CRUD
class UpdateJadwal extends DosenEvent {
  final int jadwalId;
  final int kelasId; // Added for refreshing list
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

class DeleteJadwal extends DosenEvent {
  final int jadwalId;
  final int kelasId; // For refreshing

  const DeleteJadwal(this.jadwalId, this.kelasId);

  @override
  List<Object> get props => [jadwalId, kelasId];
}

// Tugas CRUD
class UpdateTugas extends DosenEvent {
  final int tugasId;
  final String judul;
  final String deskripsi;
  final String deadline;

  const UpdateTugas({
    required this.tugasId,
    required this.judul,
    required this.deskripsi,
    required this.deadline,
  });

  @override
  List<Object> get props => [tugasId, judul, deskripsi, deadline];
}

class DeleteTugas extends DosenEvent {
  final int tugasId;
  final int kelasId; // For refreshing

  const DeleteTugas(this.tugasId, this.kelasId);

  @override
  List<Object> get props => [tugasId, kelasId];
}

// Dosen Profile Update
class UpdateDosenProfile extends DosenEvent {
  final String email;
  final String noTelp;

  const UpdateDosenProfile({
    required this.email,
    required this.noTelp,
  });

  @override
  List<Object> get props => [email, noTelp];
}

class StartMeeting extends DosenEvent {
  final int kelasId;
  final String? topikMateri;

  const StartMeeting(this.kelasId, {this.topikMateri});

  @override
  List<Object?> get props => [kelasId, topikMateri];
}

class StopMeeting extends DosenEvent {
  final int pertemuanId;
  final String? catatanDosen;

  const StopMeeting(this.pertemuanId, {this.catatanDosen});

  @override
  List<Object?> get props => [pertemuanId, catatanDosen];
}

class CheckOngoingMeeting extends DosenEvent {
  final int kelasId;

  const CheckOngoingMeeting(this.kelasId);

  @override
  List<Object> get props => [kelasId];
}

// ========== VALIDASI ABSENSI EVENTS ==========

/// Load attendance list for a specific meeting
class LoadAbsensiPertemuan extends DosenEvent {
  final int pertemuanId;

  const LoadAbsensiPertemuan(this.pertemuanId);

  @override
  List<Object> get props => [pertemuanId];
}

/// Validate a single attendance
class ValidateSingleAbsensi extends DosenEvent {
  final int absensiId;
  final bool isValid;
  final String? catatan;
  final int pertemuanId; // For refreshing list

  const ValidateSingleAbsensi({
    required this.absensiId,
    required this.isValid,
    this.catatan,
    required this.pertemuanId,
  });

  @override
  List<Object?> get props => [absensiId, isValid, catatan, pertemuanId];
}

/// Bulk validate multiple attendances
class BulkValidateAbsensi extends DosenEvent {
  final int pertemuanId;
  final List<Map<String, dynamic>> validations;

  const BulkValidateAbsensi({
    required this.pertemuanId,
    required this.validations,
  });

  @override
  List<Object> get props => [pertemuanId, validations];
}
