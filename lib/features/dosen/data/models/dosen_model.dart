import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/dosen.dart';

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

  const DosenModel._();

  Dosen toEntity() {
    return Dosen(
      dosenId: dosenId,
      prodiId: prodiId,
      nidn: nidn,
      namaDosen: namaDosen,
      email: email,
      noTelp: noTelp,
      namaProdi: namaProdi,
    );
  }
}

@freezed
class DosenResponse with _$DosenResponse {
  const factory DosenResponse({
    required List<DosenModel> data,
    required String message,
  }) = _DosenResponse;

  factory DosenResponse.fromJson(Map<String, dynamic> json) =>
      _$DosenResponseFromJson(json);
}

@freezed
class SingleDosenResponse with _$SingleDosenResponse {
  const factory SingleDosenResponse({
    required DosenModel data,
    required String message,
  }) = _SingleDosenResponse;

  factory SingleDosenResponse.fromJson(Map<String, dynamic> json) =>
      _$SingleDosenResponseFromJson(json);
}
