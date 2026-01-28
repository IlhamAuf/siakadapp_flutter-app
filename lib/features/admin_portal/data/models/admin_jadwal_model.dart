import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_jadwal_model.g.dart';

/// Admin Jadwal Model - Extended response with kelas, matakuliah, and dosen info
@JsonSerializable()
class AdminJadwalModel extends Equatable {
  @JsonKey(name: 'jadwal_id')
  final int jadwalId;

  @JsonKey(name: 'kelas_id')
  final int kelasId;

  @JsonKey(name: 'nama_kelas')
  final String? namaKelas;

  @JsonKey(name: 'mata_kuliah')
  final String? mataKuliah;

  @JsonKey(name: 'kode_mk')
  final String? kodeMk;

  final int? sks;

  final String? dosen;

  final String hari;

  @JsonKey(name: 'jam_mulai')
  final String jamMulai;

  @JsonKey(name: 'jam_selesai')
  final String jamSelesai;

  @JsonKey(name: 'ruangan_id')
  final int? ruanganId;

  @JsonKey(name: 'ruangan_kode')
  final String? ruanganKode;

  final String ruangan;

  @JsonKey(name: 'tahun_akademik')
  final String? tahunAkademik;

  const AdminJadwalModel({
    required this.jadwalId,
    required this.kelasId,
    this.namaKelas,
    this.mataKuliah,
    this.kodeMk,
    this.sks,
    this.dosen,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    this.ruanganId,
    this.ruanganKode,
    required this.ruangan,
    this.tahunAkademik,
  });

  factory AdminJadwalModel.fromJson(Map<String, dynamic> json) =>
      _$AdminJadwalModelFromJson(json);

  Map<String, dynamic> toJson() => _$AdminJadwalModelToJson(this);

  @override
  List<Object?> get props => [
        jadwalId,
        kelasId,
        namaKelas,
        mataKuliah,
        kodeMk,
        sks,
        dosen,
        hari,
        jamMulai,
        jamSelesai,
        ruanganId,
        ruanganKode,
        ruangan,
        tahunAkademik,
      ];
}
