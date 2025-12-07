// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tagihan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TagihanModelImpl _$$TagihanModelImplFromJson(Map<String, dynamic> json) =>
    _$TagihanModelImpl(
      tagihanId: (json['tagihan_id'] as num).toInt(),
      jenisTagihan: json['jenis_tagihan'] as String,
      semester: json['semester'] as String,
      jumlah: (json['jumlah'] as num).toDouble(),
      statusBayar: json['status_bayar'] as String,
      tanggalJatuhTempo: json['tanggal_jatuh_tempo'] as String,
      tanggalBayar: json['tanggal_bayar'] as String?,
    );

Map<String, dynamic> _$$TagihanModelImplToJson(_$TagihanModelImpl instance) =>
    <String, dynamic>{
      'tagihan_id': instance.tagihanId,
      'jenis_tagihan': instance.jenisTagihan,
      'semester': instance.semester,
      'jumlah': instance.jumlah,
      'status_bayar': instance.statusBayar,
      'tanggal_jatuh_tempo': instance.tanggalJatuhTempo,
      'tanggal_bayar': instance.tanggalBayar,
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
