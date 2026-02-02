import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/pengumpulan.dart';

part 'pengumpulan_model.freezed.dart';
part 'pengumpulan_model.g.dart';

@freezed
class PengumpulanModel with _$PengumpulanModel {
  const factory PengumpulanModel({
    @JsonKey(name: 'pengumpulan_id') required int pengumpulanId,
    @JsonKey(name: 'tugas_id') required int tugasId,
    @JsonKey(name: 'mahasiswa_id') required int mahasiswaId,
    @JsonKey(name: 'nama_mahasiswa') required String namaMahasiswa,
    @JsonKey(name: 'file_tugas') required String fileTugas,
    required String catatan,
    double? nilai,
    @JsonKey(name: 'komentar_dosen') String? komentarDosen,
    @JsonKey(name: 'tanggal_pengumpulan') required String tanggalPengumpulan,
    required String status,
  }) = _PengumpulanModel;

  factory PengumpulanModel.fromJson(Map<String, dynamic> json) =>
      _$PengumpulanModelFromJson(json);
}

extension PengumpulanModelX on PengumpulanModel {
  Pengumpulan toEntity() => Pengumpulan(
        pengumpulanId: pengumpulanId,
        tugasId: tugasId,
        mahasiswaId: mahasiswaId,
        namaMahasiswa: namaMahasiswa,
        fileTugas: fileTugas,
        catatan: catatan,
        nilai: nilai,
        komentarDosen: komentarDosen,
        tanggalPengumpulan: tanggalPengumpulan,
        status: status,
      );
}
