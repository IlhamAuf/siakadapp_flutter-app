import 'package:freezed_annotation/freezed_annotation.dart';

part 'mahasiswa_request.freezed.dart';
part 'mahasiswa_request.g.dart';

@freezed
class MahasiswaRequest with _$MahasiswaRequest {
  const factory MahasiswaRequest({
    @JsonKey(name: 'prodi_id') required int prodiId,
    @JsonKey(name: 'dosen_pa_id') int? dosenPaId,
    required String nim,
    @JsonKey(name: 'nama_mahasiswa') required String namaMahasiswa,
    required int angkatan,
    required String email,
    @JsonKey(name: 'no_telp') required String noTelp,
    required String alamat,
    @JsonKey(name: 'status_mahasiswa') required String statusMahasiswa,
  }) = _MahasiswaRequest;

  factory MahasiswaRequest.fromJson(Map<String, dynamic> json) =>
      _$MahasiswaRequestFromJson(json);
}
