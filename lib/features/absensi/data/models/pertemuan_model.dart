import 'package:equatable/equatable.dart';

class PertemuanModel extends Equatable {
  final int? pertemuanId;
  final int? pertemuanKe;
  final int kelasId;
  final String namaKelas;
  final String mataKuliah;
  final String kodeMk;
  final String? dosenNama;
  final String status;
  final String? waktuMulai;
  final String? windowSelesai;
  final int timeRemainingMinutes;
  final bool canAttend;
  final bool alreadyAttended;
  final String? topikMateri;

  const PertemuanModel({
    this.pertemuanId,
    this.pertemuanKe,
    required this.kelasId,
    required this.namaKelas,
    required this.mataKuliah,
    required this.kodeMk,
    this.dosenNama,
    required this.status,
    this.waktuMulai,
    this.windowSelesai,
    this.timeRemainingMinutes = 0,
    this.canAttend = false,
    this.alreadyAttended = false,
    this.topikMateri,
  });

  factory PertemuanModel.fromJson(Map<String, dynamic> json) {
    return PertemuanModel(
      pertemuanId: (json['pertemuan_id'] as num?)?.toInt(),
      pertemuanKe: (json['pertemuan_ke'] as num?)?.toInt(),
      kelasId: (json['kelas_id'] as num).toInt(),
      namaKelas: json['nama_kelas'] as String,
      mataKuliah: json['mata_kuliah'] as String,
      kodeMk: json['kode_mk'] as String,
      dosenNama: json['dosen_nama'] as String?,
      status: json['status'] as String,
      waktuMulai: json['waktu_mulai'] as String?,
      windowSelesai: json['window_selesai'] as String?,
      timeRemainingMinutes: (json['time_remaining_minutes'] as num?)?.toInt() ?? 0,
      canAttend: json['can_attend'] as bool? ?? false,
      alreadyAttended: json['already_attended'] as bool? ?? false,
      topikMateri: json['topik_materi'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'pertemuan_id': pertemuanId,
    'pertemuan_ke': pertemuanKe,
    'kelas_id': kelasId,
    'nama_kelas': namaKelas,
    'mata_kuliah': mataKuliah,
    'kode_mk': kodeMk,
    'dosen_nama': dosenNama,
    'status': status,
    'waktu_mulai': waktuMulai,
    'window_selesai': windowSelesai,
    'time_remaining_minutes': timeRemainingMinutes,
    'can_attend': canAttend,
    'already_attended': alreadyAttended,
    'topik_materi': topikMateri,
  };

  @override
  List<Object?> get props => [
        pertemuanId,
        pertemuanKe,
        kelasId,
        namaKelas,
        mataKuliah,
        kodeMk,
        dosenNama,
        status,
        waktuMulai,
        windowSelesai,
        timeRemainingMinutes,
        canAttend,
        alreadyAttended,
        topikMateri,
      ];
}

class PertemuanListResponse extends Equatable {
  final String message;
  final List<PertemuanModel> data;

  const PertemuanListResponse({
    required this.message,
    required this.data,
  });

  factory PertemuanListResponse.fromJson(Map<String, dynamic> json) {
    return PertemuanListResponse(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => PertemuanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
  
  @override
  List<Object?> get props => [message, data];
}
