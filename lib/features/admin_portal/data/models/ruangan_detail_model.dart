import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ruangan_detail_model.g.dart';

/// Model lengkap untuk data ruangan dari GET /ruangan
@JsonSerializable()
class RuanganDetailModel extends Equatable {
  @JsonKey(name: 'ruangan_id')
  final int ruanganId;

  @JsonKey(name: 'kode_ruangan')
  final String kodeRuangan;

  @JsonKey(name: 'nama_ruangan')
  final String namaRuangan;

  @JsonKey(name: 'kapasitas')
  final int? kapasitas;

  @JsonKey(name: 'gedung')
  final String? gedung;

  @JsonKey(name: 'lantai')
  final int? lantai;

  @JsonKey(name: 'fasilitas')
  final String? fasilitas;

  @JsonKey(name: 'is_active')
  final bool isActive;

  const RuanganDetailModel({
    required this.ruanganId,
    required this.kodeRuangan,
    required this.namaRuangan,
    this.kapasitas,
    this.gedung,
    this.lantai,
    this.fasilitas,
    this.isActive = true,
  });

  factory RuanganDetailModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$RuanganDetailModelToJson(this);

  /// Display name untuk tabel
  String get displayName => '$kodeRuangan - $namaRuangan';

  /// Lokasi lengkap
  String get lokasi {
    final parts = <String>[];
    if (gedung != null && gedung!.isNotEmpty) parts.add(gedung!);
    if (lantai != null) parts.add('Lantai $lantai');
    return parts.isEmpty ? '-' : parts.join(', ');
  }

  @override
  List<Object?> get props => [
        ruanganId,
        kodeRuangan,
        namaRuangan,
        kapasitas,
        gedung,
        lantai,
        fasilitas,
        isActive,
      ];
}
