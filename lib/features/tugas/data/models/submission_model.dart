import 'package:freezed_annotation/freezed_annotation.dart';

part 'submission_model.freezed.dart';
part 'submission_model.g.dart';

@freezed
class SubmissionModel with _$SubmissionModel {
  const factory SubmissionModel({
    @JsonKey(name: 'pengumpulan_id') required int submissionId,
    @JsonKey(name: 'tugas_id') required int tugasId,
    @JsonKey(name: 'mahasiswa_id') required int mahasiswaId,
    @JsonKey(name: 'nama_mahasiswa') required String namaMahasiswa,
    @JsonKey(name: 'file_tugas') required String fileTugas,
    required String catatan,
    double? nilai,
    @JsonKey(name: 'komentar_dosen') String? komentarDosen,
    @JsonKey(name: 'tanggal_pengumpulan') required String tanggalPengumpulan,
    required String status, // Diserahkan, Dinilai, Terlambat
  }) = _SubmissionModel;

  factory SubmissionModel.fromJson(Map<String, dynamic> json) =>
      _$SubmissionModelFromJson(json);
}
