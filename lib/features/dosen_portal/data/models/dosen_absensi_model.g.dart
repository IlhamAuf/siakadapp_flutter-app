// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dosen_absensi_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DosenAbsensiModelImpl _$$DosenAbsensiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DosenAbsensiModelImpl(
      absensiId: (json['absensi_id'] as num).toInt(),
      krsId: (json['krs_id'] as num?)?.toInt(),
      pertemuanKe: (json['pertemuan_ke'] as num?)?.toInt() ?? 0,
      tanggal: json['tanggal'] as String? ?? '',
      statusKehadiran: json['status_kehadiran'] as String? ?? 'Hadir',
      waktuAbsen: json['waktu_absen'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      akurasiLokasi: (json['akurasi_lokasi'] as num?)?.toDouble(),
      fotoUrl: json['foto_url'] as String?,
      isValidated: json['is_validated'] as bool? ?? false,
      validationStatus: json['validation_status'] as String?,
      validatedByNama: json['validated_by_nama'] as String?,
      mahasiswaId: (json['mahasiswa_id'] as num?)?.toInt(),
      mahasiswaNim: json['mahasiswa_nim'] as String?,
      mahasiswaNama: json['mahasiswa_nama'] as String? ?? 'Mahasiswa',
      mataKuliahNama: json['mata_kuliah_nama'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$$DosenAbsensiModelImplToJson(
        _$DosenAbsensiModelImpl instance) =>
    <String, dynamic>{
      'absensi_id': instance.absensiId,
      'krs_id': instance.krsId,
      'pertemuan_ke': instance.pertemuanKe,
      'tanggal': instance.tanggal,
      'status_kehadiran': instance.statusKehadiran,
      'waktu_absen': instance.waktuAbsen,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'akurasi_lokasi': instance.akurasiLokasi,
      'foto_url': instance.fotoUrl,
      'is_validated': instance.isValidated,
      'validation_status': instance.validationStatus,
      'validated_by_nama': instance.validatedByNama,
      'mahasiswa_id': instance.mahasiswaId,
      'mahasiswa_nim': instance.mahasiswaNim,
      'mahasiswa_nama': instance.mahasiswaNama,
      'mata_kuliah_nama': instance.mataKuliahNama,
      'created_at': instance.createdAt,
    };

_$DosenAbsensiListResponseImpl _$$DosenAbsensiListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DosenAbsensiListResponseImpl(
      status: json['status'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map(
                  (e) => DosenAbsensiModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$DosenAbsensiListResponseImplToJson(
        _$DosenAbsensiListResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

_$BulkValidateResponseImpl _$$BulkValidateResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$BulkValidateResponseImpl(
      status: json['status'] as String? ?? '',
      message: json['message'] as String? ?? '',
      totalProcessed: (json['total_processed'] as num?)?.toInt() ?? 0,
      totalValid: (json['total_valid'] as num?)?.toInt() ?? 0,
      totalInvalid: (json['total_invalid'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$BulkValidateResponseImplToJson(
        _$BulkValidateResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'total_processed': instance.totalProcessed,
      'total_valid': instance.totalValid,
      'total_invalid': instance.totalInvalid,
    };
