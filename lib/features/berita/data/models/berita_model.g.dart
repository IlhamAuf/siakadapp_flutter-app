// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'berita_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BeritaModelImpl _$$BeritaModelImplFromJson(Map<String, dynamic> json) =>
    _$BeritaModelImpl(
      beritaId: (json['berita_id'] as num).toInt(),
      judul: json['judul'] as String,
      konten: json['konten'] as String,
      penulis: json['penulis'] as String,
      kategori: json['kategori'] as String,
      tanggalTerbit: json['tanggal_terbit'] as String,
    );

Map<String, dynamic> _$$BeritaModelImplToJson(_$BeritaModelImpl instance) =>
    <String, dynamic>{
      'berita_id': instance.beritaId,
      'judul': instance.judul,
      'konten': instance.konten,
      'penulis': instance.penulis,
      'kategori': instance.kategori,
      'tanggal_terbit': instance.tanggalTerbit,
    };
