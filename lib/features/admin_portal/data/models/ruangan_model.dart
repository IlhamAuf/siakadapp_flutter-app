import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ruangan_model.g.dart';

/// Model untuk data ruangan dari GET /ruangan/available
@JsonSerializable()
class RuanganModel extends Equatable {
  @JsonKey(name: 'ruangan_id')
  final int ruanganId;

  @JsonKey(name: 'kode_ruangan')
  final String kodeRuangan;

  @JsonKey(name: 'nama_ruangan')
  final String namaRuangan;

  const RuanganModel({
    required this.ruanganId,
    required this.kodeRuangan,
    required this.namaRuangan,
  });

  factory RuanganModel.fromJson(Map<String, dynamic> json) =>
      _$RuanganModelFromJson(json);

  Map<String, dynamic> toJson() => _$RuanganModelToJson(this);

  /// Display name untuk dropdown
  String get displayName => '$kodeRuangan - $namaRuangan';

  @override
  List<Object?> get props => [ruanganId, kodeRuangan, namaRuangan];
}
