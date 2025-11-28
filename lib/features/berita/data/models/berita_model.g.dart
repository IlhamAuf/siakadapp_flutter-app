// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'berita_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BeritaModelImpl _$$BeritaModelImplFromJson(Map<String, dynamic> json) =>
    _$BeritaModelImpl(
      id: (json['id'] as num).toInt(),
      judul: json['judul'] as String,
      konten: json['konten'] as String,
      penulis: json['penulis'] as String,
      kategori: json['kategori'] as String,
      gambarUrl: json['gambar_url'] as String?,
      isPublished: json['is_published'] as bool,
      tanggalTerbit: json['tanggal_terbit'] as String,
    );

Map<String, dynamic> _$$BeritaModelImplToJson(_$BeritaModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'judul': instance.judul,
      'konten': instance.konten,
      'penulis': instance.penulis,
      'kategori': instance.kategori,
      'gambar_url': instance.gambarUrl,
      'is_published': instance.isPublished,
      'tanggal_terbit': instance.tanggalTerbit,
    };
