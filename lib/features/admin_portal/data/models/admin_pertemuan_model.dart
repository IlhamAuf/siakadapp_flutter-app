import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_pertemuan_model.g.dart';

@JsonSerializable()
class AdminPertemuanModel extends Equatable {
  @JsonKey(name: 'pertemuan_id')
  final int pertemuanId;

  @JsonKey(name: 'pertemuan_ke')
  final int pertemuanKe;

  @JsonKey(name: 'kelas_id')
  final int kelasId;

  @JsonKey(name: 'nama_kelas')
  final String namaKelas;

  @JsonKey(name: 'mata_kuliah')
  final String mataKuliah;

  @JsonKey(name: 'kode_mk')
  final String? kodeMk;

  @JsonKey(name: 'tanggal_pertemuan')
  final String? tanggalPertemuan;

  @JsonKey(name: 'waktu_mulai')
  final String? waktuMulai;

  @JsonKey(name: 'waktu_selesai')
  final String? waktuSelesai;

  @JsonKey(name: 'jam_terjadwal')
  final String? jamTerjadwal;

  final String status; // Berlangsung, Selesai, Dibatalkan

  @JsonKey(name: 'is_auto_started')
  final bool isAutoStarted;

  @JsonKey(name: 'topik_materi')
  final String? topikMateri;

  @JsonKey(name: 'dosen_nama')
  final String? dosenNama;

  @JsonKey(name: 'ruangan_id')
  final int? ruanganId;

  @JsonKey(name: 'ruangan_nama')
  final String? ruanganNama;

  const AdminPertemuanModel({
    required this.pertemuanId,
    required this.pertemuanKe,
    required this.kelasId,
    required this.namaKelas,
    required this.mataKuliah,
    this.kodeMk,
    this.tanggalPertemuan,
    this.waktuMulai,
    this.waktuSelesai,
    this.jamTerjadwal,
    required this.status,
    this.isAutoStarted = false,
    this.topikMateri,
    this.dosenNama,
    this.ruanganId,
    this.ruanganNama,
  });

  factory AdminPertemuanModel.fromJson(Map<String, dynamic> json) =>
      _$AdminPertemuanModelFromJson(json);

  Map<String, dynamic> toJson() => _$AdminPertemuanModelToJson(this);

  @override
  List<Object?> get props => [
        pertemuanId,
        pertemuanKe,
        kelasId,
        namaKelas,
        mataKuliah,
        kodeMk,
        tanggalPertemuan,
        waktuMulai,
        waktuSelesai,
        jamTerjadwal,
        status,
        isAutoStarted,
        topikMateri,
        topikMateri,
        dosenNama,
        ruanganId,
        ruanganNama,
      ];
}

@JsonSerializable()
class AdminPertemuanListResponse {
  final bool success;
  final String message;
  final List<AdminPertemuanModel> data;

  const AdminPertemuanListResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory AdminPertemuanListResponse.fromJson(Map<String, dynamic> json) =>
      _$AdminPertemuanListResponseFromJson(json);
}
