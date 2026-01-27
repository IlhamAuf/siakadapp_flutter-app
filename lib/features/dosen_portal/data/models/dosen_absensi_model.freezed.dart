// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dosen_absensi_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DosenAbsensiModel _$DosenAbsensiModelFromJson(Map<String, dynamic> json) {
  return _DosenAbsensiModel.fromJson(json);
}

/// @nodoc
mixin _$DosenAbsensiModel {
  @JsonKey(name: 'absensi_id')
  int get absensiId => throw _privateConstructorUsedError;
  @JsonKey(name: 'krs_id')
  int? get krsId => throw _privateConstructorUsedError;
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe => throw _privateConstructorUsedError;
  String get tanggal => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_kehadiran')
  String get statusKehadiran => throw _privateConstructorUsedError;
  @JsonKey(name: 'waktu_absen')
  String? get waktuAbsen => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'akurasi_lokasi')
  double? get akurasiLokasi => throw _privateConstructorUsedError;
  @JsonKey(name: 'foto_url')
  String? get fotoUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_validated')
  bool get isValidated => throw _privateConstructorUsedError;
  @JsonKey(name: 'validation_status')
  String? get validationStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'validated_by_nama')
  String? get validatedByNama => throw _privateConstructorUsedError;
  @JsonKey(name: 'mahasiswa_id')
  int? get mahasiswaId => throw _privateConstructorUsedError;
  @JsonKey(name: 'mahasiswa_nim')
  String? get mahasiswaNim => throw _privateConstructorUsedError;
  @JsonKey(name: 'mahasiswa_nama')
  String get mahasiswaNama => throw _privateConstructorUsedError;
  @JsonKey(name: 'mata_kuliah_nama')
  String? get mataKuliahNama => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DosenAbsensiModelCopyWith<DosenAbsensiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DosenAbsensiModelCopyWith<$Res> {
  factory $DosenAbsensiModelCopyWith(
          DosenAbsensiModel value, $Res Function(DosenAbsensiModel) then) =
      _$DosenAbsensiModelCopyWithImpl<$Res, DosenAbsensiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'absensi_id') int absensiId,
      @JsonKey(name: 'krs_id') int? krsId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      String tanggal,
      @JsonKey(name: 'status_kehadiran') String statusKehadiran,
      @JsonKey(name: 'waktu_absen') String? waktuAbsen,
      double? latitude,
      double? longitude,
      @JsonKey(name: 'akurasi_lokasi') double? akurasiLokasi,
      @JsonKey(name: 'foto_url') String? fotoUrl,
      @JsonKey(name: 'is_validated') bool isValidated,
      @JsonKey(name: 'validation_status') String? validationStatus,
      @JsonKey(name: 'validated_by_nama') String? validatedByNama,
      @JsonKey(name: 'mahasiswa_id') int? mahasiswaId,
      @JsonKey(name: 'mahasiswa_nim') String? mahasiswaNim,
      @JsonKey(name: 'mahasiswa_nama') String mahasiswaNama,
      @JsonKey(name: 'mata_kuliah_nama') String? mataKuliahNama,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class _$DosenAbsensiModelCopyWithImpl<$Res, $Val extends DosenAbsensiModel>
    implements $DosenAbsensiModelCopyWith<$Res> {
  _$DosenAbsensiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? absensiId = null,
    Object? krsId = freezed,
    Object? pertemuanKe = null,
    Object? tanggal = null,
    Object? statusKehadiran = null,
    Object? waktuAbsen = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? akurasiLokasi = freezed,
    Object? fotoUrl = freezed,
    Object? isValidated = null,
    Object? validationStatus = freezed,
    Object? validatedByNama = freezed,
    Object? mahasiswaId = freezed,
    Object? mahasiswaNim = freezed,
    Object? mahasiswaNama = null,
    Object? mataKuliahNama = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      absensiId: null == absensiId
          ? _value.absensiId
          : absensiId // ignore: cast_nullable_to_non_nullable
              as int,
      krsId: freezed == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int?,
      pertemuanKe: null == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int,
      tanggal: null == tanggal
          ? _value.tanggal
          : tanggal // ignore: cast_nullable_to_non_nullable
              as String,
      statusKehadiran: null == statusKehadiran
          ? _value.statusKehadiran
          : statusKehadiran // ignore: cast_nullable_to_non_nullable
              as String,
      waktuAbsen: freezed == waktuAbsen
          ? _value.waktuAbsen
          : waktuAbsen // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      akurasiLokasi: freezed == akurasiLokasi
          ? _value.akurasiLokasi
          : akurasiLokasi // ignore: cast_nullable_to_non_nullable
              as double?,
      fotoUrl: freezed == fotoUrl
          ? _value.fotoUrl
          : fotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isValidated: null == isValidated
          ? _value.isValidated
          : isValidated // ignore: cast_nullable_to_non_nullable
              as bool,
      validationStatus: freezed == validationStatus
          ? _value.validationStatus
          : validationStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      validatedByNama: freezed == validatedByNama
          ? _value.validatedByNama
          : validatedByNama // ignore: cast_nullable_to_non_nullable
              as String?,
      mahasiswaId: freezed == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int?,
      mahasiswaNim: freezed == mahasiswaNim
          ? _value.mahasiswaNim
          : mahasiswaNim // ignore: cast_nullable_to_non_nullable
              as String?,
      mahasiswaNama: null == mahasiswaNama
          ? _value.mahasiswaNama
          : mahasiswaNama // ignore: cast_nullable_to_non_nullable
              as String,
      mataKuliahNama: freezed == mataKuliahNama
          ? _value.mataKuliahNama
          : mataKuliahNama // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DosenAbsensiModelImplCopyWith<$Res>
    implements $DosenAbsensiModelCopyWith<$Res> {
  factory _$$DosenAbsensiModelImplCopyWith(_$DosenAbsensiModelImpl value,
          $Res Function(_$DosenAbsensiModelImpl) then) =
      __$$DosenAbsensiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'absensi_id') int absensiId,
      @JsonKey(name: 'krs_id') int? krsId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      String tanggal,
      @JsonKey(name: 'status_kehadiran') String statusKehadiran,
      @JsonKey(name: 'waktu_absen') String? waktuAbsen,
      double? latitude,
      double? longitude,
      @JsonKey(name: 'akurasi_lokasi') double? akurasiLokasi,
      @JsonKey(name: 'foto_url') String? fotoUrl,
      @JsonKey(name: 'is_validated') bool isValidated,
      @JsonKey(name: 'validation_status') String? validationStatus,
      @JsonKey(name: 'validated_by_nama') String? validatedByNama,
      @JsonKey(name: 'mahasiswa_id') int? mahasiswaId,
      @JsonKey(name: 'mahasiswa_nim') String? mahasiswaNim,
      @JsonKey(name: 'mahasiswa_nama') String mahasiswaNama,
      @JsonKey(name: 'mata_kuliah_nama') String? mataKuliahNama,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class __$$DosenAbsensiModelImplCopyWithImpl<$Res>
    extends _$DosenAbsensiModelCopyWithImpl<$Res, _$DosenAbsensiModelImpl>
    implements _$$DosenAbsensiModelImplCopyWith<$Res> {
  __$$DosenAbsensiModelImplCopyWithImpl(_$DosenAbsensiModelImpl _value,
      $Res Function(_$DosenAbsensiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? absensiId = null,
    Object? krsId = freezed,
    Object? pertemuanKe = null,
    Object? tanggal = null,
    Object? statusKehadiran = null,
    Object? waktuAbsen = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? akurasiLokasi = freezed,
    Object? fotoUrl = freezed,
    Object? isValidated = null,
    Object? validationStatus = freezed,
    Object? validatedByNama = freezed,
    Object? mahasiswaId = freezed,
    Object? mahasiswaNim = freezed,
    Object? mahasiswaNama = null,
    Object? mataKuliahNama = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$DosenAbsensiModelImpl(
      absensiId: null == absensiId
          ? _value.absensiId
          : absensiId // ignore: cast_nullable_to_non_nullable
              as int,
      krsId: freezed == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int?,
      pertemuanKe: null == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int,
      tanggal: null == tanggal
          ? _value.tanggal
          : tanggal // ignore: cast_nullable_to_non_nullable
              as String,
      statusKehadiran: null == statusKehadiran
          ? _value.statusKehadiran
          : statusKehadiran // ignore: cast_nullable_to_non_nullable
              as String,
      waktuAbsen: freezed == waktuAbsen
          ? _value.waktuAbsen
          : waktuAbsen // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      akurasiLokasi: freezed == akurasiLokasi
          ? _value.akurasiLokasi
          : akurasiLokasi // ignore: cast_nullable_to_non_nullable
              as double?,
      fotoUrl: freezed == fotoUrl
          ? _value.fotoUrl
          : fotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isValidated: null == isValidated
          ? _value.isValidated
          : isValidated // ignore: cast_nullable_to_non_nullable
              as bool,
      validationStatus: freezed == validationStatus
          ? _value.validationStatus
          : validationStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      validatedByNama: freezed == validatedByNama
          ? _value.validatedByNama
          : validatedByNama // ignore: cast_nullable_to_non_nullable
              as String?,
      mahasiswaId: freezed == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int?,
      mahasiswaNim: freezed == mahasiswaNim
          ? _value.mahasiswaNim
          : mahasiswaNim // ignore: cast_nullable_to_non_nullable
              as String?,
      mahasiswaNama: null == mahasiswaNama
          ? _value.mahasiswaNama
          : mahasiswaNama // ignore: cast_nullable_to_non_nullable
              as String,
      mataKuliahNama: freezed == mataKuliahNama
          ? _value.mataKuliahNama
          : mataKuliahNama // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DosenAbsensiModelImpl implements _DosenAbsensiModel {
  const _$DosenAbsensiModelImpl(
      {@JsonKey(name: 'absensi_id') required this.absensiId,
      @JsonKey(name: 'krs_id') this.krsId,
      @JsonKey(name: 'pertemuan_ke') this.pertemuanKe = 0,
      this.tanggal = '',
      @JsonKey(name: 'status_kehadiran') this.statusKehadiran = 'Hadir',
      @JsonKey(name: 'waktu_absen') this.waktuAbsen,
      this.latitude,
      this.longitude,
      @JsonKey(name: 'akurasi_lokasi') this.akurasiLokasi,
      @JsonKey(name: 'foto_url') this.fotoUrl,
      @JsonKey(name: 'is_validated') this.isValidated = false,
      @JsonKey(name: 'validation_status') this.validationStatus,
      @JsonKey(name: 'validated_by_nama') this.validatedByNama,
      @JsonKey(name: 'mahasiswa_id') this.mahasiswaId,
      @JsonKey(name: 'mahasiswa_nim') this.mahasiswaNim,
      @JsonKey(name: 'mahasiswa_nama') this.mahasiswaNama = 'Mahasiswa',
      @JsonKey(name: 'mata_kuliah_nama') this.mataKuliahNama,
      @JsonKey(name: 'created_at') this.createdAt});

  factory _$DosenAbsensiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosenAbsensiModelImplFromJson(json);

  @override
  @JsonKey(name: 'absensi_id')
  final int absensiId;
  @override
  @JsonKey(name: 'krs_id')
  final int? krsId;
  @override
  @JsonKey(name: 'pertemuan_ke')
  final int pertemuanKe;
  @override
  @JsonKey()
  final String tanggal;
  @override
  @JsonKey(name: 'status_kehadiran')
  final String statusKehadiran;
  @override
  @JsonKey(name: 'waktu_absen')
  final String? waktuAbsen;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  @JsonKey(name: 'akurasi_lokasi')
  final double? akurasiLokasi;
  @override
  @JsonKey(name: 'foto_url')
  final String? fotoUrl;
  @override
  @JsonKey(name: 'is_validated')
  final bool isValidated;
  @override
  @JsonKey(name: 'validation_status')
  final String? validationStatus;
  @override
  @JsonKey(name: 'validated_by_nama')
  final String? validatedByNama;
  @override
  @JsonKey(name: 'mahasiswa_id')
  final int? mahasiswaId;
  @override
  @JsonKey(name: 'mahasiswa_nim')
  final String? mahasiswaNim;
  @override
  @JsonKey(name: 'mahasiswa_nama')
  final String mahasiswaNama;
  @override
  @JsonKey(name: 'mata_kuliah_nama')
  final String? mataKuliahNama;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;

  @override
  String toString() {
    return 'DosenAbsensiModel(absensiId: $absensiId, krsId: $krsId, pertemuanKe: $pertemuanKe, tanggal: $tanggal, statusKehadiran: $statusKehadiran, waktuAbsen: $waktuAbsen, latitude: $latitude, longitude: $longitude, akurasiLokasi: $akurasiLokasi, fotoUrl: $fotoUrl, isValidated: $isValidated, validationStatus: $validationStatus, validatedByNama: $validatedByNama, mahasiswaId: $mahasiswaId, mahasiswaNim: $mahasiswaNim, mahasiswaNama: $mahasiswaNama, mataKuliahNama: $mataKuliahNama, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DosenAbsensiModelImpl &&
            (identical(other.absensiId, absensiId) ||
                other.absensiId == absensiId) &&
            (identical(other.krsId, krsId) || other.krsId == krsId) &&
            (identical(other.pertemuanKe, pertemuanKe) ||
                other.pertemuanKe == pertemuanKe) &&
            (identical(other.tanggal, tanggal) || other.tanggal == tanggal) &&
            (identical(other.statusKehadiran, statusKehadiran) ||
                other.statusKehadiran == statusKehadiran) &&
            (identical(other.waktuAbsen, waktuAbsen) ||
                other.waktuAbsen == waktuAbsen) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.akurasiLokasi, akurasiLokasi) ||
                other.akurasiLokasi == akurasiLokasi) &&
            (identical(other.fotoUrl, fotoUrl) || other.fotoUrl == fotoUrl) &&
            (identical(other.isValidated, isValidated) ||
                other.isValidated == isValidated) &&
            (identical(other.validationStatus, validationStatus) ||
                other.validationStatus == validationStatus) &&
            (identical(other.validatedByNama, validatedByNama) ||
                other.validatedByNama == validatedByNama) &&
            (identical(other.mahasiswaId, mahasiswaId) ||
                other.mahasiswaId == mahasiswaId) &&
            (identical(other.mahasiswaNim, mahasiswaNim) ||
                other.mahasiswaNim == mahasiswaNim) &&
            (identical(other.mahasiswaNama, mahasiswaNama) ||
                other.mahasiswaNama == mahasiswaNama) &&
            (identical(other.mataKuliahNama, mataKuliahNama) ||
                other.mataKuliahNama == mataKuliahNama) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      absensiId,
      krsId,
      pertemuanKe,
      tanggal,
      statusKehadiran,
      waktuAbsen,
      latitude,
      longitude,
      akurasiLokasi,
      fotoUrl,
      isValidated,
      validationStatus,
      validatedByNama,
      mahasiswaId,
      mahasiswaNim,
      mahasiswaNama,
      mataKuliahNama,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DosenAbsensiModelImplCopyWith<_$DosenAbsensiModelImpl> get copyWith =>
      __$$DosenAbsensiModelImplCopyWithImpl<_$DosenAbsensiModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DosenAbsensiModelImplToJson(
      this,
    );
  }
}

abstract class _DosenAbsensiModel implements DosenAbsensiModel {
  const factory _DosenAbsensiModel(
          {@JsonKey(name: 'absensi_id') required final int absensiId,
          @JsonKey(name: 'krs_id') final int? krsId,
          @JsonKey(name: 'pertemuan_ke') final int pertemuanKe,
          final String tanggal,
          @JsonKey(name: 'status_kehadiran') final String statusKehadiran,
          @JsonKey(name: 'waktu_absen') final String? waktuAbsen,
          final double? latitude,
          final double? longitude,
          @JsonKey(name: 'akurasi_lokasi') final double? akurasiLokasi,
          @JsonKey(name: 'foto_url') final String? fotoUrl,
          @JsonKey(name: 'is_validated') final bool isValidated,
          @JsonKey(name: 'validation_status') final String? validationStatus,
          @JsonKey(name: 'validated_by_nama') final String? validatedByNama,
          @JsonKey(name: 'mahasiswa_id') final int? mahasiswaId,
          @JsonKey(name: 'mahasiswa_nim') final String? mahasiswaNim,
          @JsonKey(name: 'mahasiswa_nama') final String mahasiswaNama,
          @JsonKey(name: 'mata_kuliah_nama') final String? mataKuliahNama,
          @JsonKey(name: 'created_at') final String? createdAt}) =
      _$DosenAbsensiModelImpl;

  factory _DosenAbsensiModel.fromJson(Map<String, dynamic> json) =
      _$DosenAbsensiModelImpl.fromJson;

  @override
  @JsonKey(name: 'absensi_id')
  int get absensiId;
  @override
  @JsonKey(name: 'krs_id')
  int? get krsId;
  @override
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe;
  @override
  String get tanggal;
  @override
  @JsonKey(name: 'status_kehadiran')
  String get statusKehadiran;
  @override
  @JsonKey(name: 'waktu_absen')
  String? get waktuAbsen;
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  @JsonKey(name: 'akurasi_lokasi')
  double? get akurasiLokasi;
  @override
  @JsonKey(name: 'foto_url')
  String? get fotoUrl;
  @override
  @JsonKey(name: 'is_validated')
  bool get isValidated;
  @override
  @JsonKey(name: 'validation_status')
  String? get validationStatus;
  @override
  @JsonKey(name: 'validated_by_nama')
  String? get validatedByNama;
  @override
  @JsonKey(name: 'mahasiswa_id')
  int? get mahasiswaId;
  @override
  @JsonKey(name: 'mahasiswa_nim')
  String? get mahasiswaNim;
  @override
  @JsonKey(name: 'mahasiswa_nama')
  String get mahasiswaNama;
  @override
  @JsonKey(name: 'mata_kuliah_nama')
  String? get mataKuliahNama;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$DosenAbsensiModelImplCopyWith<_$DosenAbsensiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DosenAbsensiListResponse _$DosenAbsensiListResponseFromJson(
    Map<String, dynamic> json) {
  return _DosenAbsensiListResponse.fromJson(json);
}

/// @nodoc
mixin _$DosenAbsensiListResponse {
  String get status => throw _privateConstructorUsedError;
  List<DosenAbsensiModel> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DosenAbsensiListResponseCopyWith<DosenAbsensiListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DosenAbsensiListResponseCopyWith<$Res> {
  factory $DosenAbsensiListResponseCopyWith(DosenAbsensiListResponse value,
          $Res Function(DosenAbsensiListResponse) then) =
      _$DosenAbsensiListResponseCopyWithImpl<$Res, DosenAbsensiListResponse>;
  @useResult
  $Res call({String status, List<DosenAbsensiModel> data});
}

/// @nodoc
class _$DosenAbsensiListResponseCopyWithImpl<$Res,
        $Val extends DosenAbsensiListResponse>
    implements $DosenAbsensiListResponseCopyWith<$Res> {
  _$DosenAbsensiListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<DosenAbsensiModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DosenAbsensiListResponseImplCopyWith<$Res>
    implements $DosenAbsensiListResponseCopyWith<$Res> {
  factory _$$DosenAbsensiListResponseImplCopyWith(
          _$DosenAbsensiListResponseImpl value,
          $Res Function(_$DosenAbsensiListResponseImpl) then) =
      __$$DosenAbsensiListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, List<DosenAbsensiModel> data});
}

/// @nodoc
class __$$DosenAbsensiListResponseImplCopyWithImpl<$Res>
    extends _$DosenAbsensiListResponseCopyWithImpl<$Res,
        _$DosenAbsensiListResponseImpl>
    implements _$$DosenAbsensiListResponseImplCopyWith<$Res> {
  __$$DosenAbsensiListResponseImplCopyWithImpl(
      _$DosenAbsensiListResponseImpl _value,
      $Res Function(_$DosenAbsensiListResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
  }) {
    return _then(_$DosenAbsensiListResponseImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<DosenAbsensiModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DosenAbsensiListResponseImpl implements _DosenAbsensiListResponse {
  const _$DosenAbsensiListResponseImpl(
      {this.status = '', final List<DosenAbsensiModel> data = const []})
      : _data = data;

  factory _$DosenAbsensiListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosenAbsensiListResponseImplFromJson(json);

  @override
  @JsonKey()
  final String status;
  final List<DosenAbsensiModel> _data;
  @override
  @JsonKey()
  List<DosenAbsensiModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'DosenAbsensiListResponse(status: $status, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DosenAbsensiListResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, status, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DosenAbsensiListResponseImplCopyWith<_$DosenAbsensiListResponseImpl>
      get copyWith => __$$DosenAbsensiListResponseImplCopyWithImpl<
          _$DosenAbsensiListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DosenAbsensiListResponseImplToJson(
      this,
    );
  }
}

abstract class _DosenAbsensiListResponse implements DosenAbsensiListResponse {
  const factory _DosenAbsensiListResponse(
      {final String status,
      final List<DosenAbsensiModel> data}) = _$DosenAbsensiListResponseImpl;

  factory _DosenAbsensiListResponse.fromJson(Map<String, dynamic> json) =
      _$DosenAbsensiListResponseImpl.fromJson;

  @override
  String get status;
  @override
  List<DosenAbsensiModel> get data;
  @override
  @JsonKey(ignore: true)
  _$$DosenAbsensiListResponseImplCopyWith<_$DosenAbsensiListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

BulkValidateResponse _$BulkValidateResponseFromJson(Map<String, dynamic> json) {
  return _BulkValidateResponse.fromJson(json);
}

/// @nodoc
mixin _$BulkValidateResponse {
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_processed')
  int get totalProcessed => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_valid')
  int get totalValid => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_invalid')
  int get totalInvalid => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BulkValidateResponseCopyWith<BulkValidateResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BulkValidateResponseCopyWith<$Res> {
  factory $BulkValidateResponseCopyWith(BulkValidateResponse value,
          $Res Function(BulkValidateResponse) then) =
      _$BulkValidateResponseCopyWithImpl<$Res, BulkValidateResponse>;
  @useResult
  $Res call(
      {String status,
      String message,
      @JsonKey(name: 'total_processed') int totalProcessed,
      @JsonKey(name: 'total_valid') int totalValid,
      @JsonKey(name: 'total_invalid') int totalInvalid});
}

/// @nodoc
class _$BulkValidateResponseCopyWithImpl<$Res,
        $Val extends BulkValidateResponse>
    implements $BulkValidateResponseCopyWith<$Res> {
  _$BulkValidateResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? totalProcessed = null,
    Object? totalValid = null,
    Object? totalInvalid = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      totalProcessed: null == totalProcessed
          ? _value.totalProcessed
          : totalProcessed // ignore: cast_nullable_to_non_nullable
              as int,
      totalValid: null == totalValid
          ? _value.totalValid
          : totalValid // ignore: cast_nullable_to_non_nullable
              as int,
      totalInvalid: null == totalInvalid
          ? _value.totalInvalid
          : totalInvalid // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BulkValidateResponseImplCopyWith<$Res>
    implements $BulkValidateResponseCopyWith<$Res> {
  factory _$$BulkValidateResponseImplCopyWith(_$BulkValidateResponseImpl value,
          $Res Function(_$BulkValidateResponseImpl) then) =
      __$$BulkValidateResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String status,
      String message,
      @JsonKey(name: 'total_processed') int totalProcessed,
      @JsonKey(name: 'total_valid') int totalValid,
      @JsonKey(name: 'total_invalid') int totalInvalid});
}

/// @nodoc
class __$$BulkValidateResponseImplCopyWithImpl<$Res>
    extends _$BulkValidateResponseCopyWithImpl<$Res, _$BulkValidateResponseImpl>
    implements _$$BulkValidateResponseImplCopyWith<$Res> {
  __$$BulkValidateResponseImplCopyWithImpl(_$BulkValidateResponseImpl _value,
      $Res Function(_$BulkValidateResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? totalProcessed = null,
    Object? totalValid = null,
    Object? totalInvalid = null,
  }) {
    return _then(_$BulkValidateResponseImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      totalProcessed: null == totalProcessed
          ? _value.totalProcessed
          : totalProcessed // ignore: cast_nullable_to_non_nullable
              as int,
      totalValid: null == totalValid
          ? _value.totalValid
          : totalValid // ignore: cast_nullable_to_non_nullable
              as int,
      totalInvalid: null == totalInvalid
          ? _value.totalInvalid
          : totalInvalid // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BulkValidateResponseImpl implements _BulkValidateResponse {
  const _$BulkValidateResponseImpl(
      {this.status = '',
      this.message = '',
      @JsonKey(name: 'total_processed') this.totalProcessed = 0,
      @JsonKey(name: 'total_valid') this.totalValid = 0,
      @JsonKey(name: 'total_invalid') this.totalInvalid = 0});

  factory _$BulkValidateResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$BulkValidateResponseImplFromJson(json);

  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey(name: 'total_processed')
  final int totalProcessed;
  @override
  @JsonKey(name: 'total_valid')
  final int totalValid;
  @override
  @JsonKey(name: 'total_invalid')
  final int totalInvalid;

  @override
  String toString() {
    return 'BulkValidateResponse(status: $status, message: $message, totalProcessed: $totalProcessed, totalValid: $totalValid, totalInvalid: $totalInvalid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BulkValidateResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.totalProcessed, totalProcessed) ||
                other.totalProcessed == totalProcessed) &&
            (identical(other.totalValid, totalValid) ||
                other.totalValid == totalValid) &&
            (identical(other.totalInvalid, totalInvalid) ||
                other.totalInvalid == totalInvalid));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, status, message, totalProcessed, totalValid, totalInvalid);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BulkValidateResponseImplCopyWith<_$BulkValidateResponseImpl>
      get copyWith =>
          __$$BulkValidateResponseImplCopyWithImpl<_$BulkValidateResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BulkValidateResponseImplToJson(
      this,
    );
  }
}

abstract class _BulkValidateResponse implements BulkValidateResponse {
  const factory _BulkValidateResponse(
          {final String status,
          final String message,
          @JsonKey(name: 'total_processed') final int totalProcessed,
          @JsonKey(name: 'total_valid') final int totalValid,
          @JsonKey(name: 'total_invalid') final int totalInvalid}) =
      _$BulkValidateResponseImpl;

  factory _BulkValidateResponse.fromJson(Map<String, dynamic> json) =
      _$BulkValidateResponseImpl.fromJson;

  @override
  String get status;
  @override
  String get message;
  @override
  @JsonKey(name: 'total_processed')
  int get totalProcessed;
  @override
  @JsonKey(name: 'total_valid')
  int get totalValid;
  @override
  @JsonKey(name: 'total_invalid')
  int get totalInvalid;
  @override
  @JsonKey(ignore: true)
  _$$BulkValidateResponseImplCopyWith<_$BulkValidateResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
