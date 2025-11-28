import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/tugas.dart';

part 'tugas_model.freezed.dart';
part 'tugas_model.g.dart';

@freezed
class TugasModel with _$TugasModel {
  const factory TugasModel({
    @JsonKey(name: 'tugas_id') required int tugasId,
    @JsonKey(name: 'kelas_id') required int kelasId,
    required String judul,
    required String deskripsi,
    required String deadline,
    required String jenis,
    @JsonKey(name: 'file_soal') required String fileSoal,
    double? nilai,
    @JsonKey(name: 'komentar_dosen') String? komentarDosen,
    @JsonKey(name: 'file_tugas') String? fileTugas,
    String? catatan,
  }) = _TugasModel;

  factory TugasModel.fromJson(Map<String, dynamic> json) =>
      _$TugasModelFromJson(json);
}

extension TugasModelX on TugasModel {
  Tugas toEntity() => Tugas(
        tugasId: tugasId,
        kelasId: kelasId,
        judul: judul,
        deskripsi: deskripsi,
        deadline: deadline,
        jenis: jenis,
        fileSoal: fileSoal,
        nilai: nilai,
        komentarDosen: komentarDosen,
        fileTugas: fileTugas,
        catatan: catatan,
      );
}
