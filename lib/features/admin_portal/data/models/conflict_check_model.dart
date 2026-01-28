import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'conflict_check_model.g.dart';

/// Model untuk response POST /ruangan/check-conflict
@JsonSerializable()
class ConflictCheckModel extends Equatable {
  @JsonKey(name: 'has_conflict')
  final bool hasConflict;

  final String message;

  @JsonKey(name: 'conflicting_slot')
  final ConflictingSlot? conflictingSlot;

  const ConflictCheckModel({
    required this.hasConflict,
    required this.message,
    this.conflictingSlot,
  });

  factory ConflictCheckModel.fromJson(Map<String, dynamic> json) =>
      _$ConflictCheckModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConflictCheckModelToJson(this);

  @override
  List<Object?> get props => [hasConflict, message, conflictingSlot];
}

@JsonSerializable()
class ConflictingSlot extends Equatable {
  @JsonKey(name: 'jadwal_id')
  final int jadwalId;

  @JsonKey(name: 'kelas_id')
  final int kelasId;

  @JsonKey(name: 'nama_kelas')
  final String namaKelas;

  @JsonKey(name: 'mata_kuliah')
  final String mataKuliah;

  final String dosen;
  final String hari;

  @JsonKey(name: 'jam_mulai')
  final String jamMulai;

  @JsonKey(name: 'jam_selesai')
  final String jamSelesai;

  const ConflictingSlot({
    required this.jadwalId,
    required this.kelasId,
    required this.namaKelas,
    required this.mataKuliah,
    required this.dosen,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
  });

  factory ConflictingSlot.fromJson(Map<String, dynamic> json) =>
      _$ConflictingSlotFromJson(json);

  Map<String, dynamic> toJson() => _$ConflictingSlotToJson(this);

  @override
  List<Object?> get props => [
        jadwalId,
        kelasId,
        namaKelas,
        mataKuliah,
        dosen,
        hari,
        jamMulai,
        jamSelesai,
      ];
}
