import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../features/mahasiswa/data/models/mahasiswa_model.dart';
import '../../domain/entities/tagihan.dart';

part 'tagihan_model.freezed.dart';
part 'tagihan_model.g.dart';

@freezed
class TagihanModel with _$TagihanModel {
  const TagihanModel._();

  const factory TagihanModel({
    @JsonKey(name: 'tagihan_id') required int tagihanId,
    @JsonKey(name: 'mahasiswa_id') int? mahasiswaId,
    @JsonKey(name: 'tahun_akademik_id') required int tahunAkademikId,
    @JsonKey(name: 'jumlah_tagihan') required double jumlah,
    required String deskripsi,
    @JsonKey(name: 'status_pembayaran') required String statusBayar,
    @JsonKey(name: 'tanggal_jatuh_tempo') required String tanggalJatuhTempo,
    @JsonKey(name: 'tanggal_bayar') String? tanggalBayar,
    @JsonKey(name: 'tanggal_terbit') String? tanggalTerbit,
    MahasiswaModel? mahasiswa,
  }) = _TagihanModel;

  factory TagihanModel.fromJson(Map<String, dynamic> json) =>
      _$TagihanModelFromJson(json);

  Tagihan toEntity() {
    // Parse deskripsi to get separate fields or allow editing
    // Format assumed: "JenisTagihan Semester X"
    String jenis = 'Lainnya';
    String sem = '1';
    
    // Simple heuristic parser
    if (deskripsi.toLowerCase().contains('spp')) {
      jenis = 'SPP';
    } else if (deskripsi.toLowerCase().contains('dpp')) {
      jenis = 'DPP';
    } else if (deskripsi.toLowerCase().contains('wisuda')) {
      jenis = 'Wisuda';
    } else if (deskripsi.toLowerCase().contains('kkn')) {
      jenis = 'KKN';
    }

    final semesterMatch = RegExp(r'Semester\s+(\d+)').firstMatch(deskripsi);
    if (semesterMatch != null) {
      sem = semesterMatch.group(1) ?? '1';
    }

    return Tagihan(
        tagihanId: tagihanId,
        mahasiswaId: mahasiswaId,
        tahunAkademikId: tahunAkademikId,
        jenisTagihan: jenis,
        semester: sem,
        jumlah: jumlah,
        statusBayar: statusBayar,
        tanggalJatuhTempo: DateTime.parse(tanggalJatuhTempo),
        tanggalBayar: tanggalBayar != null ? DateTime.parse(tanggalBayar!) : null,
        tanggalTerbit: tanggalTerbit != null ? DateTime.parse(tanggalTerbit!) : null, // Add this
        mahasiswa: mahasiswa?.toEntity(),
      );
  }
}

@freezed
class PembayaranHistoryModel with _$PembayaranHistoryModel {
  const PembayaranHistoryModel._();

  const factory PembayaranHistoryModel({
    @JsonKey(name: 'pembayaran_id') required int pembayaranId,
    @JsonKey(name: 'tagihan_id') required int tagihanId,
    @JsonKey(name: 'jumlah_bayar') required double jumlahBayar,
    @JsonKey(name: 'metode_bayar') required String metodeBayar,
    @JsonKey(name: 'tanggal_bayar') required String tanggalBayar,
    @JsonKey(name: 'bukti_url') String? buktiUrl,
  }) = _PembayaranHistoryModel;

  factory PembayaranHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$PembayaranHistoryModelFromJson(json);

  PembayaranHistory toEntity() => PembayaranHistory(
        pembayaranId: pembayaranId,
        tagihanId: tagihanId,
        jumlahBayar: jumlahBayar,
        metodeBayar: metodeBayar,
        tanggalBayar: DateTime.parse(tanggalBayar),
        buktiUrl: buktiUrl,
      );
}

@freezed
class TagihanResponse with _$TagihanResponse {
  const factory TagihanResponse({
    List<TagihanModel>? data,
    required String message,
  }) = _TagihanResponse;

  factory TagihanResponse.fromJson(Map<String, dynamic> json) =>
      _$TagihanResponseFromJson(json);
}

@freezed
class PembayaranHistoryResponse with _$PembayaranHistoryResponse {
  const factory PembayaranHistoryResponse({
    List<PembayaranHistoryModel>? data,
    required String message,
  }) = _PembayaranHistoryResponse;

  factory PembayaranHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$PembayaranHistoryResponseFromJson(json);
}
