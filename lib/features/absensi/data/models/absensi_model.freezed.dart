// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'absensi_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AbsensiModel _$AbsensiModelFromJson(Map<String, dynamic> json) {
  return _AbsensiModel.fromJson(json);
}

/// @nodoc
mixin _$AbsensiModel {
  @JsonKey(name: 'absensi_id')
  int? get absensiId => throw _privateConstructorUsedError;
  @JsonKey(name: 'krs_id')
  int get krsId => throw _privateConstructorUsedError;
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe => throw _privateConstructorUsedError;
  String get tanggal => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_kehadiran')
  String get statusKehadiran => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'akurasi_lokasi')
  double? get akurasiLokasi => throw _privateConstructorUsedError;
  @JsonKey(name: 'foto_url')
  String? get fotoUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AbsensiModelCopyWith<AbsensiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AbsensiModelCopyWith<$Res> {
  factory $AbsensiModelCopyWith(
          AbsensiModel value, $Res Function(AbsensiModel) then) =
      _$AbsensiModelCopyWithImpl<$Res, AbsensiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'absensi_id') int? absensiId,
      @JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      String tanggal,
      @JsonKey(name: 'status_kehadiran') String statusKehadiran,
      double? latitude,
      double? longitude,
      @JsonKey(name: 'akurasi_lokasi') double? akurasiLokasi,
      @JsonKey(name: 'foto_url') String? fotoUrl});
}

/// @nodoc
class _$AbsensiModelCopyWithImpl<$Res, $Val extends AbsensiModel>
    implements $AbsensiModelCopyWith<$Res> {
  _$AbsensiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? absensiId = freezed,
    Object? krsId = null,
    Object? pertemuanKe = null,
    Object? tanggal = null,
    Object? statusKehadiran = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? akurasiLokasi = freezed,
    Object? fotoUrl = freezed,
  }) {
    return _then(_value.copyWith(
      absensiId: freezed == absensiId
          ? _value.absensiId
          : absensiId // ignore: cast_nullable_to_non_nullable
              as int?,
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AbsensiModelImplCopyWith<$Res>
    implements $AbsensiModelCopyWith<$Res> {
  factory _$$AbsensiModelImplCopyWith(
          _$AbsensiModelImpl value, $Res Function(_$AbsensiModelImpl) then) =
      __$$AbsensiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'absensi_id') int? absensiId,
      @JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      String tanggal,
      @JsonKey(name: 'status_kehadiran') String statusKehadiran,
      double? latitude,
      double? longitude,
      @JsonKey(name: 'akurasi_lokasi') double? akurasiLokasi,
      @JsonKey(name: 'foto_url') String? fotoUrl});
}

/// @nodoc
class __$$AbsensiModelImplCopyWithImpl<$Res>
    extends _$AbsensiModelCopyWithImpl<$Res, _$AbsensiModelImpl>
    implements _$$AbsensiModelImplCopyWith<$Res> {
  __$$AbsensiModelImplCopyWithImpl(
      _$AbsensiModelImpl _value, $Res Function(_$AbsensiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? absensiId = freezed,
    Object? krsId = null,
    Object? pertemuanKe = null,
    Object? tanggal = null,
    Object? statusKehadiran = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? akurasiLokasi = freezed,
    Object? fotoUrl = freezed,
  }) {
    return _then(_$AbsensiModelImpl(
      absensiId: freezed == absensiId
          ? _value.absensiId
          : absensiId // ignore: cast_nullable_to_non_nullable
              as int?,
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int,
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AbsensiModelImpl implements _AbsensiModel {
  const _$AbsensiModelImpl(
      {@JsonKey(name: 'absensi_id') this.absensiId,
      @JsonKey(name: 'krs_id') required this.krsId,
      @JsonKey(name: 'pertemuan_ke') required this.pertemuanKe,
      this.tanggal = '-',
      @JsonKey(name: 'status_kehadiran') this.statusKehadiran = '-',
      this.latitude,
      this.longitude,
      @JsonKey(name: 'akurasi_lokasi') this.akurasiLokasi,
      @JsonKey(name: 'foto_url') this.fotoUrl});

  factory _$AbsensiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbsensiModelImplFromJson(json);

  @override
  @JsonKey(name: 'absensi_id')
  final int? absensiId;
  @override
  @JsonKey(name: 'krs_id')
  final int krsId;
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
  String toString() {
    return 'AbsensiModel(absensiId: $absensiId, krsId: $krsId, pertemuanKe: $pertemuanKe, tanggal: $tanggal, statusKehadiran: $statusKehadiran, latitude: $latitude, longitude: $longitude, akurasiLokasi: $akurasiLokasi, fotoUrl: $fotoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbsensiModelImpl &&
            (identical(other.absensiId, absensiId) ||
                other.absensiId == absensiId) &&
            (identical(other.krsId, krsId) || other.krsId == krsId) &&
            (identical(other.pertemuanKe, pertemuanKe) ||
                other.pertemuanKe == pertemuanKe) &&
            (identical(other.tanggal, tanggal) || other.tanggal == tanggal) &&
            (identical(other.statusKehadiran, statusKehadiran) ||
                other.statusKehadiran == statusKehadiran) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.akurasiLokasi, akurasiLokasi) ||
                other.akurasiLokasi == akurasiLokasi) &&
            (identical(other.fotoUrl, fotoUrl) || other.fotoUrl == fotoUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, absensiId, krsId, pertemuanKe,
      tanggal, statusKehadiran, latitude, longitude, akurasiLokasi, fotoUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AbsensiModelImplCopyWith<_$AbsensiModelImpl> get copyWith =>
      __$$AbsensiModelImplCopyWithImpl<_$AbsensiModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AbsensiModelImplToJson(
      this,
    );
  }
}

abstract class _AbsensiModel implements AbsensiModel {
  const factory _AbsensiModel(
      {@JsonKey(name: 'absensi_id') final int? absensiId,
      @JsonKey(name: 'krs_id') required final int krsId,
      @JsonKey(name: 'pertemuan_ke') required final int pertemuanKe,
      final String tanggal,
      @JsonKey(name: 'status_kehadiran') final String statusKehadiran,
      final double? latitude,
      final double? longitude,
      @JsonKey(name: 'akurasi_lokasi') final double? akurasiLokasi,
      @JsonKey(name: 'foto_url') final String? fotoUrl}) = _$AbsensiModelImpl;

  factory _AbsensiModel.fromJson(Map<String, dynamic> json) =
      _$AbsensiModelImpl.fromJson;

  @override
  @JsonKey(name: 'absensi_id')
  int? get absensiId;
  @override
  @JsonKey(name: 'krs_id')
  int get krsId;
  @override
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe;
  @override
  String get tanggal;
  @override
  @JsonKey(name: 'status_kehadiran')
  String get statusKehadiran;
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
  @JsonKey(ignore: true)
  _$$AbsensiModelImplCopyWith<_$AbsensiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AbsensiStatsModel _$AbsensiStatsModelFromJson(Map<String, dynamic> json) {
  return _AbsensiStatsModel.fromJson(json);
}

/// @nodoc
mixin _$AbsensiStatsModel {
  @JsonKey(name: 'total_pertemuan')
  int get totalAbsensi => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_hadir')
  int get totalHadir => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_izin')
  int get totalIzin => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_sakit')
  int get totalSakit => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_alpha')
  int get totalAlpha => throw _privateConstructorUsedError;
  @JsonKey(name: 'persentase_hadir')
  double get persentaseKehadiran => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AbsensiStatsModelCopyWith<AbsensiStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AbsensiStatsModelCopyWith<$Res> {
  factory $AbsensiStatsModelCopyWith(
          AbsensiStatsModel value, $Res Function(AbsensiStatsModel) then) =
      _$AbsensiStatsModelCopyWithImpl<$Res, AbsensiStatsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_pertemuan') int totalAbsensi,
      @JsonKey(name: 'total_hadir') int totalHadir,
      @JsonKey(name: 'total_izin') int totalIzin,
      @JsonKey(name: 'total_sakit') int totalSakit,
      @JsonKey(name: 'total_alpha') int totalAlpha,
      @JsonKey(name: 'persentase_hadir') double persentaseKehadiran});
}

/// @nodoc
class _$AbsensiStatsModelCopyWithImpl<$Res, $Val extends AbsensiStatsModel>
    implements $AbsensiStatsModelCopyWith<$Res> {
  _$AbsensiStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalAbsensi = null,
    Object? totalHadir = null,
    Object? totalIzin = null,
    Object? totalSakit = null,
    Object? totalAlpha = null,
    Object? persentaseKehadiran = null,
  }) {
    return _then(_value.copyWith(
      totalAbsensi: null == totalAbsensi
          ? _value.totalAbsensi
          : totalAbsensi // ignore: cast_nullable_to_non_nullable
              as int,
      totalHadir: null == totalHadir
          ? _value.totalHadir
          : totalHadir // ignore: cast_nullable_to_non_nullable
              as int,
      totalIzin: null == totalIzin
          ? _value.totalIzin
          : totalIzin // ignore: cast_nullable_to_non_nullable
              as int,
      totalSakit: null == totalSakit
          ? _value.totalSakit
          : totalSakit // ignore: cast_nullable_to_non_nullable
              as int,
      totalAlpha: null == totalAlpha
          ? _value.totalAlpha
          : totalAlpha // ignore: cast_nullable_to_non_nullable
              as int,
      persentaseKehadiran: null == persentaseKehadiran
          ? _value.persentaseKehadiran
          : persentaseKehadiran // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AbsensiStatsModelImplCopyWith<$Res>
    implements $AbsensiStatsModelCopyWith<$Res> {
  factory _$$AbsensiStatsModelImplCopyWith(_$AbsensiStatsModelImpl value,
          $Res Function(_$AbsensiStatsModelImpl) then) =
      __$$AbsensiStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_pertemuan') int totalAbsensi,
      @JsonKey(name: 'total_hadir') int totalHadir,
      @JsonKey(name: 'total_izin') int totalIzin,
      @JsonKey(name: 'total_sakit') int totalSakit,
      @JsonKey(name: 'total_alpha') int totalAlpha,
      @JsonKey(name: 'persentase_hadir') double persentaseKehadiran});
}

/// @nodoc
class __$$AbsensiStatsModelImplCopyWithImpl<$Res>
    extends _$AbsensiStatsModelCopyWithImpl<$Res, _$AbsensiStatsModelImpl>
    implements _$$AbsensiStatsModelImplCopyWith<$Res> {
  __$$AbsensiStatsModelImplCopyWithImpl(_$AbsensiStatsModelImpl _value,
      $Res Function(_$AbsensiStatsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalAbsensi = null,
    Object? totalHadir = null,
    Object? totalIzin = null,
    Object? totalSakit = null,
    Object? totalAlpha = null,
    Object? persentaseKehadiran = null,
  }) {
    return _then(_$AbsensiStatsModelImpl(
      totalAbsensi: null == totalAbsensi
          ? _value.totalAbsensi
          : totalAbsensi // ignore: cast_nullable_to_non_nullable
              as int,
      totalHadir: null == totalHadir
          ? _value.totalHadir
          : totalHadir // ignore: cast_nullable_to_non_nullable
              as int,
      totalIzin: null == totalIzin
          ? _value.totalIzin
          : totalIzin // ignore: cast_nullable_to_non_nullable
              as int,
      totalSakit: null == totalSakit
          ? _value.totalSakit
          : totalSakit // ignore: cast_nullable_to_non_nullable
              as int,
      totalAlpha: null == totalAlpha
          ? _value.totalAlpha
          : totalAlpha // ignore: cast_nullable_to_non_nullable
              as int,
      persentaseKehadiran: null == persentaseKehadiran
          ? _value.persentaseKehadiran
          : persentaseKehadiran // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AbsensiStatsModelImpl implements _AbsensiStatsModel {
  const _$AbsensiStatsModelImpl(
      {@JsonKey(name: 'total_pertemuan') this.totalAbsensi = 0,
      @JsonKey(name: 'total_hadir') this.totalHadir = 0,
      @JsonKey(name: 'total_izin') this.totalIzin = 0,
      @JsonKey(name: 'total_sakit') this.totalSakit = 0,
      @JsonKey(name: 'total_alpha') this.totalAlpha = 0,
      @JsonKey(name: 'persentase_hadir') this.persentaseKehadiran = 0.0});

  factory _$AbsensiStatsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbsensiStatsModelImplFromJson(json);

  @override
  @JsonKey(name: 'total_pertemuan')
  final int totalAbsensi;
  @override
  @JsonKey(name: 'total_hadir')
  final int totalHadir;
  @override
  @JsonKey(name: 'total_izin')
  final int totalIzin;
  @override
  @JsonKey(name: 'total_sakit')
  final int totalSakit;
  @override
  @JsonKey(name: 'total_alpha')
  final int totalAlpha;
  @override
  @JsonKey(name: 'persentase_hadir')
  final double persentaseKehadiran;

  @override
  String toString() {
    return 'AbsensiStatsModel(totalAbsensi: $totalAbsensi, totalHadir: $totalHadir, totalIzin: $totalIzin, totalSakit: $totalSakit, totalAlpha: $totalAlpha, persentaseKehadiran: $persentaseKehadiran)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbsensiStatsModelImpl &&
            (identical(other.totalAbsensi, totalAbsensi) ||
                other.totalAbsensi == totalAbsensi) &&
            (identical(other.totalHadir, totalHadir) ||
                other.totalHadir == totalHadir) &&
            (identical(other.totalIzin, totalIzin) ||
                other.totalIzin == totalIzin) &&
            (identical(other.totalSakit, totalSakit) ||
                other.totalSakit == totalSakit) &&
            (identical(other.totalAlpha, totalAlpha) ||
                other.totalAlpha == totalAlpha) &&
            (identical(other.persentaseKehadiran, persentaseKehadiran) ||
                other.persentaseKehadiran == persentaseKehadiran));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, totalAbsensi, totalHadir,
      totalIzin, totalSakit, totalAlpha, persentaseKehadiran);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AbsensiStatsModelImplCopyWith<_$AbsensiStatsModelImpl> get copyWith =>
      __$$AbsensiStatsModelImplCopyWithImpl<_$AbsensiStatsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AbsensiStatsModelImplToJson(
      this,
    );
  }
}

abstract class _AbsensiStatsModel implements AbsensiStatsModel {
  const factory _AbsensiStatsModel(
      {@JsonKey(name: 'total_pertemuan') final int totalAbsensi,
      @JsonKey(name: 'total_hadir') final int totalHadir,
      @JsonKey(name: 'total_izin') final int totalIzin,
      @JsonKey(name: 'total_sakit') final int totalSakit,
      @JsonKey(name: 'total_alpha') final int totalAlpha,
      @JsonKey(name: 'persentase_hadir')
      final double persentaseKehadiran}) = _$AbsensiStatsModelImpl;

  factory _AbsensiStatsModel.fromJson(Map<String, dynamic> json) =
      _$AbsensiStatsModelImpl.fromJson;

  @override
  @JsonKey(name: 'total_pertemuan')
  int get totalAbsensi;
  @override
  @JsonKey(name: 'total_hadir')
  int get totalHadir;
  @override
  @JsonKey(name: 'total_izin')
  int get totalIzin;
  @override
  @JsonKey(name: 'total_sakit')
  int get totalSakit;
  @override
  @JsonKey(name: 'total_alpha')
  int get totalAlpha;
  @override
  @JsonKey(name: 'persentase_hadir')
  double get persentaseKehadiran;
  @override
  @JsonKey(ignore: true)
  _$$AbsensiStatsModelImplCopyWith<_$AbsensiStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AbsensiResponse _$AbsensiResponseFromJson(Map<String, dynamic> json) {
  return _AbsensiResponse.fromJson(json);
}

/// @nodoc
mixin _$AbsensiResponse {
  String get message => throw _privateConstructorUsedError;
  List<AbsensiModel> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AbsensiResponseCopyWith<AbsensiResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AbsensiResponseCopyWith<$Res> {
  factory $AbsensiResponseCopyWith(
          AbsensiResponse value, $Res Function(AbsensiResponse) then) =
      _$AbsensiResponseCopyWithImpl<$Res, AbsensiResponse>;
  @useResult
  $Res call({String message, List<AbsensiModel> data});
}

/// @nodoc
class _$AbsensiResponseCopyWithImpl<$Res, $Val extends AbsensiResponse>
    implements $AbsensiResponseCopyWith<$Res> {
  _$AbsensiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<AbsensiModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AbsensiResponseImplCopyWith<$Res>
    implements $AbsensiResponseCopyWith<$Res> {
  factory _$$AbsensiResponseImplCopyWith(_$AbsensiResponseImpl value,
          $Res Function(_$AbsensiResponseImpl) then) =
      __$$AbsensiResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, List<AbsensiModel> data});
}

/// @nodoc
class __$$AbsensiResponseImplCopyWithImpl<$Res>
    extends _$AbsensiResponseCopyWithImpl<$Res, _$AbsensiResponseImpl>
    implements _$$AbsensiResponseImplCopyWith<$Res> {
  __$$AbsensiResponseImplCopyWithImpl(
      _$AbsensiResponseImpl _value, $Res Function(_$AbsensiResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$AbsensiResponseImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<AbsensiModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AbsensiResponseImpl implements _AbsensiResponse {
  const _$AbsensiResponseImpl(
      {this.message = '', final List<AbsensiModel> data = const []})
      : _data = data;

  factory _$AbsensiResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbsensiResponseImplFromJson(json);

  @override
  @JsonKey()
  final String message;
  final List<AbsensiModel> _data;
  @override
  @JsonKey()
  List<AbsensiModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'AbsensiResponse(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbsensiResponseImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AbsensiResponseImplCopyWith<_$AbsensiResponseImpl> get copyWith =>
      __$$AbsensiResponseImplCopyWithImpl<_$AbsensiResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AbsensiResponseImplToJson(
      this,
    );
  }
}

abstract class _AbsensiResponse implements AbsensiResponse {
  const factory _AbsensiResponse(
      {final String message,
      final List<AbsensiModel> data}) = _$AbsensiResponseImpl;

  factory _AbsensiResponse.fromJson(Map<String, dynamic> json) =
      _$AbsensiResponseImpl.fromJson;

  @override
  String get message;
  @override
  List<AbsensiModel> get data;
  @override
  @JsonKey(ignore: true)
  _$$AbsensiResponseImplCopyWith<_$AbsensiResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AbsensiStatsResponse _$AbsensiStatsResponseFromJson(Map<String, dynamic> json) {
  return _AbsensiStatsResponse.fromJson(json);
}

/// @nodoc
mixin _$AbsensiStatsResponse {
  String get message => throw _privateConstructorUsedError;
  AbsensiStatsModel get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AbsensiStatsResponseCopyWith<AbsensiStatsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AbsensiStatsResponseCopyWith<$Res> {
  factory $AbsensiStatsResponseCopyWith(AbsensiStatsResponse value,
          $Res Function(AbsensiStatsResponse) then) =
      _$AbsensiStatsResponseCopyWithImpl<$Res, AbsensiStatsResponse>;
  @useResult
  $Res call({String message, AbsensiStatsModel data});

  $AbsensiStatsModelCopyWith<$Res> get data;
}

/// @nodoc
class _$AbsensiStatsResponseCopyWithImpl<$Res,
        $Val extends AbsensiStatsResponse>
    implements $AbsensiStatsResponseCopyWith<$Res> {
  _$AbsensiStatsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as AbsensiStatsModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AbsensiStatsModelCopyWith<$Res> get data {
    return $AbsensiStatsModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AbsensiStatsResponseImplCopyWith<$Res>
    implements $AbsensiStatsResponseCopyWith<$Res> {
  factory _$$AbsensiStatsResponseImplCopyWith(_$AbsensiStatsResponseImpl value,
          $Res Function(_$AbsensiStatsResponseImpl) then) =
      __$$AbsensiStatsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, AbsensiStatsModel data});

  @override
  $AbsensiStatsModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$AbsensiStatsResponseImplCopyWithImpl<$Res>
    extends _$AbsensiStatsResponseCopyWithImpl<$Res, _$AbsensiStatsResponseImpl>
    implements _$$AbsensiStatsResponseImplCopyWith<$Res> {
  __$$AbsensiStatsResponseImplCopyWithImpl(_$AbsensiStatsResponseImpl _value,
      $Res Function(_$AbsensiStatsResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$AbsensiStatsResponseImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as AbsensiStatsModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AbsensiStatsResponseImpl implements _AbsensiStatsResponse {
  const _$AbsensiStatsResponseImpl(
      {this.message = '', this.data = const AbsensiStatsModel()});

  factory _$AbsensiStatsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbsensiStatsResponseImplFromJson(json);

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final AbsensiStatsModel data;

  @override
  String toString() {
    return 'AbsensiStatsResponse(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbsensiStatsResponseImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AbsensiStatsResponseImplCopyWith<_$AbsensiStatsResponseImpl>
      get copyWith =>
          __$$AbsensiStatsResponseImplCopyWithImpl<_$AbsensiStatsResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AbsensiStatsResponseImplToJson(
      this,
    );
  }
}

abstract class _AbsensiStatsResponse implements AbsensiStatsResponse {
  const factory _AbsensiStatsResponse(
      {final String message,
      final AbsensiStatsModel data}) = _$AbsensiStatsResponseImpl;

  factory _AbsensiStatsResponse.fromJson(Map<String, dynamic> json) =
      _$AbsensiStatsResponseImpl.fromJson;

  @override
  String get message;
  @override
  AbsensiStatsModel get data;
  @override
  @JsonKey(ignore: true)
  _$$AbsensiStatsResponseImplCopyWith<_$AbsensiStatsResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
