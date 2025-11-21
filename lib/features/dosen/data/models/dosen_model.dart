import 'package:freezed_annotation/freezed_annotation.dart';

part 'dosen_model.freezed.dart';
part 'dosen_model.g.dart';

@freezed
class DosenModel with _$DosenModel {
  const factory DosenModel({
    @JsonKey(name: 'dosen_id') required int dosenId,
    @JsonKey(name: 'prodi_id') required int prodiId,
    required String nidn,
    @JsonKey(name: 'nama_dosen') required String namaDosen,
    required String email,
    @JsonKey(name: 'no_telp') required String noTelp,
    @JsonKey(name: 'nama_prodi') String? namaProdi,
  }) = _DosenModel;

  factory DosenModel.fromJson(Map<String, dynamic> json) =>
      _$DosenModelFromJson(json);
}
