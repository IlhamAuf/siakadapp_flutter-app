// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tagihan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TagihanModelImpl _$$TagihanModelImplFromJson(Map<String, dynamic> json) =>
    _$TagihanModelImpl(
      tagihanId: (json['tagihan_id'] as num).toInt(),
      mahasiswaId: (json['mahasiswa_id'] as num?)?.toInt(),
      tahunAkademikId: (json['tahun_akademik_id'] as num).toInt(),
      jumlah: (json['jumlah_tagihan'] as num).toDouble(),
      deskripsi: json['deskripsi'] as String,
      statusBayar: json['status_pembayaran'] as String,
      tanggalJatuhTempo: json['tanggal_jatuh_tempo'] as String,
      tanggalBayar: json['tanggal_bayar'] as String?,
      tanggalTerbit: json['tanggal_terbit'] as String?,
      mahasiswa: json['mahasiswa'] == null
          ? null
          : MahasiswaModel.fromJson(json['mahasiswa'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TagihanModelImplToJson(_$TagihanModelImpl instance) =>
    <String, dynamic>{
      'tagihan_id': instance.tagihanId,
      'mahasiswa_id': instance.mahasiswaId,
      'tahun_akademik_id': instance.tahunAkademikId,
      'jumlah_tagihan': instance.jumlah,
      'deskripsi': instance.deskripsi,
      'status_pembayaran': instance.statusBayar,
      'tanggal_jatuh_tempo': instance.tanggalJatuhTempo,
      'tanggal_bayar': instance.tanggalBayar,
      'tanggal_terbit': instance.tanggalTerbit,
      'mahasiswa': instance.mahasiswa,
    };

_$PembayaranHistoryModelImpl _$$PembayaranHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PembayaranHistoryModelImpl(
      pembayaranId: (json['pembayaran_id'] as num).toInt(),
      tagihanId: (json['tagihan_id'] as num).toInt(),
      jumlahBayar: (json['jumlah_bayar'] as num).toDouble(),
      metodeBayar: json['metode_bayar'] as String,
      tanggalBayar: json['tanggal_bayar'] as String,
      buktiUrl: json['bukti_url'] as String?,
    );

Map<String, dynamic> _$$PembayaranHistoryModelImplToJson(
        _$PembayaranHistoryModelImpl instance) =>
    <String, dynamic>{
      'pembayaran_id': instance.pembayaranId,
      'tagihan_id': instance.tagihanId,
      'jumlah_bayar': instance.jumlahBayar,
      'metode_bayar': instance.metodeBayar,
      'tanggal_bayar': instance.tanggalBayar,
      'bukti_url': instance.buktiUrl,
    };

_$TagihanResponseImpl _$$TagihanResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TagihanResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TagihanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$TagihanResponseImplToJson(
        _$TagihanResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };

_$PembayaranHistoryResponseImpl _$$PembayaranHistoryResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PembayaranHistoryResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => PembayaranHistoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$PembayaranHistoryResponseImplToJson(
        _$PembayaranHistoryResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
    };
