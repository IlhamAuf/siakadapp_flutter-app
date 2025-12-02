import 'package:freezed_annotation/freezed_annotation.dart';

part 'submission_model.freezed.dart';
part 'submission_model.g.dart';

@freezed
class SubmissionModel with _$SubmissionModel {
  const factory SubmissionModel({
    @JsonKey(name: 'submission_id') required int submissionId,
    @JsonKey(name: 'tugas_id') required int tugasId,
    @JsonKey(name: 'mahasiswa_id') required int mahasiswaId,
    @JsonKey(name: 'nama_mahasiswa') required String namaMahasiswa,
    @JsonKey(name: 'nim') required String nim,
    @JsonKey(name: 'file_tugas') required String fileTugas,
    @JsonKey(name: 'tanggal_pengumpulan') required String tanggalPengumpulan,
    double? nilai,
    @JsonKey(name: 'komentar_dosen') String? komentarDosen,
    @JsonKey(name: 'status_penilaian') required String statusPenilaian, // Dinilai, Belum Dinilai
  }) = _SubmissionModel;

  factory SubmissionModel.fromJson(Map<String, dynamic> json) =>
      _$SubmissionModelFromJson(json);
}
