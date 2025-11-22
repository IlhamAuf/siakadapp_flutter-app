import 'package:freezed_annotation/freezed_annotation.dart';

part 'program_studi_model.freezed.dart';
part 'program_studi_model.g.dart';

@freezed
class ProgramStudiModel with _$ProgramStudiModel {
  const factory ProgramStudiModel({
    @JsonKey(name: 'prodi_id') required int prodiId,
    @JsonKey(name: 'fakultas_id') required int fakultasId,
    @JsonKey(name: 'kode_prodi') required String kodeProdi,
    @JsonKey(name: 'nama_prodi') required String namaProdi,
    required String jenjang,
    @JsonKey(name: 'nama_fakultas') String? namaFakultas,
  }) = _ProgramStudiModel;

  factory ProgramStudiModel.fromJson(Map<String, dynamic> json) =>
      _$ProgramStudiModelFromJson(json);
}

@freezed
class ProgramStudiResponse with _$ProgramStudiResponse {
  const factory ProgramStudiResponse({
    required List<ProgramStudiModel> data,
    required String message,
  }) = _ProgramStudiResponse;

  factory ProgramStudiResponse.fromJson(Map<String, dynamic> json) =>
      _$ProgramStudiResponseFromJson(json);
}

@freezed
class SingleProgramStudiResponse with _$SingleProgramStudiResponse {
  const factory SingleProgramStudiResponse({
    required ProgramStudiModel data,
    required String message,
  }) = _SingleProgramStudiResponse;

  factory SingleProgramStudiResponse.fromJson(Map<String, dynamic> json) =>
      _$SingleProgramStudiResponseFromJson(json);
}
