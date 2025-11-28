import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/berita.dart';

part 'berita_model.freezed.dart';
part 'berita_model.g.dart';

@freezed
class BeritaModel with _$BeritaModel {
  const factory BeritaModel({
    required int id,
    required String judul,
    required String konten,
    required String penulis,
    required String kategori,
    @JsonKey(name: 'gambar_url') String? gambarUrl,
    @JsonKey(name: 'is_published') required bool isPublished,
    @JsonKey(name: 'tanggal_terbit') required String tanggalTerbit,
  }) = _BeritaModel;

  factory BeritaModel.fromJson(Map<String, dynamic> json) =>
      _$BeritaModelFromJson(json);
}

extension BeritaModelX on BeritaModel {
  Berita toEntity() => Berita(
        id: id,
        judul: judul,
        konten: konten,
        penulis: penulis,
        kategori: kategori,
        gambarUrl: gambarUrl,
        isPublished: isPublished,
        tanggalTerbit: tanggalTerbit,
      );
}
