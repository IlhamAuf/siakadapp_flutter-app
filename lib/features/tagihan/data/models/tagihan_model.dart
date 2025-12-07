import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/tagihan.dart';

part 'tagihan_model.freezed.dart';
part 'tagihan_model.g.dart';

@freezed
class TagihanModel with _$TagihanModel {
  const TagihanModel._();

  const factory TagihanModel({
    @JsonKey(name: 'tagihan_id') required int tagihanId,
    @JsonKey(name: 'jenis_tagihan') required String jenisTagihan,
    required String semester,
    required double jumlah,
    @JsonKey(name: 'status_bayar') required String statusBayar,
    @JsonKey(name: 'tanggal_jatuh_tempo') required String tanggalJatuhTempo,
    @JsonKey(name: 'tanggal_bayar') String? tanggalBayar,
  }) = _TagihanModel;

  factory TagihanModel.fromJson(Map<String, dynamic> json) =>
      _$TagihanModelFromJson(json);

  Tagihan toEntity() => Tagihan(
        tagihanId: tagihanId,
        jenisTagihan: jenisTagihan,
        semester: semester,
        jumlah: jumlah,
        statusBayar: statusBayar,
        tanggalJatuhTempo: DateTime.parse(tanggalJatuhTempo),
        tanggalBayar: tanggalBayar != null ? DateTime.parse(tanggalBayar!) : null,
      );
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
