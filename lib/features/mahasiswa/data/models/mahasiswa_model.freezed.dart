// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mahasiswa_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MahasiswaModel _$MahasiswaModelFromJson(Map<String, dynamic> json) {
  return _MahasiswaModel.fromJson(json);
}

/// @nodoc
mixin _$MahasiswaModel {
  @JsonKey(name: 'mahasiswa_id')
  int get mahasiswaId => throw _privateConstructorUsedError;
  @JsonKey(name: 'prodi_id')
  int get prodiId => throw _privateConstructorUsedError;
  @JsonKey(name: 'dosen_pa_id')
  int? get dosenPaId => throw _privateConstructorUsedError;
  String get nim => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_mahasiswa')
  String get namaMahasiswa => throw _privateConstructorUsedError;
  int get angkatan => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_telp')
  String? get noTelp => throw _privateConstructorUsedError;
  String? get alamat => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_mahasiswa')
  String get statusMahasiswa => throw _privateConstructorUsedError;
  @JsonKey(name: 'ipk_kumulatif')
  double? get ipkKumulatif => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_sks_lulus')
  int? get totalSksLulus => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_prodi')
  String? get namaProdi => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_dosen_pa')
  String? get namaDosenPa => throw _privateConstructorUsedError;
  @JsonKey(name: 'foto_url')
  String? get fotoUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MahasiswaModelCopyWith<MahasiswaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MahasiswaModelCopyWith<$Res> {
  factory $MahasiswaModelCopyWith(
          MahasiswaModel value, $Res Function(MahasiswaModel) then) =
      _$MahasiswaModelCopyWithImpl<$Res, MahasiswaModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'dosen_pa_id') int? dosenPaId,
      String nim,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      int angkatan,
      String email,
      @JsonKey(name: 'no_telp') String? noTelp,
      String? alamat,
      @JsonKey(name: 'status_mahasiswa') String statusMahasiswa,
      @JsonKey(name: 'ipk_kumulatif') double? ipkKumulatif,
      @JsonKey(name: 'total_sks_lulus') int? totalSksLulus,
      @JsonKey(name: 'nama_prodi') String? namaProdi,
      @JsonKey(name: 'nama_dosen_pa') String? namaDosenPa,
      @JsonKey(name: 'foto_url') String? fotoUrl});
}

/// @nodoc
class _$MahasiswaModelCopyWithImpl<$Res, $Val extends MahasiswaModel>
    implements $MahasiswaModelCopyWith<$Res> {
  _$MahasiswaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mahasiswaId = null,
    Object? prodiId = null,
    Object? dosenPaId = freezed,
    Object? nim = null,
    Object? namaMahasiswa = null,
    Object? angkatan = null,
    Object? email = null,
    Object? noTelp = freezed,
    Object? alamat = freezed,
    Object? statusMahasiswa = null,
    Object? ipkKumulatif = freezed,
    Object? totalSksLulus = freezed,
    Object? namaProdi = freezed,
    Object? namaDosenPa = freezed,
    Object? fotoUrl = freezed,
  }) {
    return _then(_value.copyWith(
      mahasiswaId: null == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int,
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
      dosenPaId: freezed == dosenPaId
          ? _value.dosenPaId
          : dosenPaId // ignore: cast_nullable_to_non_nullable
              as int?,
      nim: null == nim
          ? _value.nim
          : nim // ignore: cast_nullable_to_non_nullable
              as String,
      namaMahasiswa: null == namaMahasiswa
          ? _value.namaMahasiswa
          : namaMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
      angkatan: null == angkatan
          ? _value.angkatan
          : angkatan // ignore: cast_nullable_to_non_nullable
              as int,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      noTelp: freezed == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String?,
      alamat: freezed == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as String?,
      statusMahasiswa: null == statusMahasiswa
          ? _value.statusMahasiswa
          : statusMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
      ipkKumulatif: freezed == ipkKumulatif
          ? _value.ipkKumulatif
          : ipkKumulatif // ignore: cast_nullable_to_non_nullable
              as double?,
      totalSksLulus: freezed == totalSksLulus
          ? _value.totalSksLulus
          : totalSksLulus // ignore: cast_nullable_to_non_nullable
              as int?,
      namaProdi: freezed == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String?,
      namaDosenPa: freezed == namaDosenPa
          ? _value.namaDosenPa
          : namaDosenPa // ignore: cast_nullable_to_non_nullable
              as String?,
      fotoUrl: freezed == fotoUrl
          ? _value.fotoUrl
          : fotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MahasiswaModelImplCopyWith<$Res>
    implements $MahasiswaModelCopyWith<$Res> {
  factory _$$MahasiswaModelImplCopyWith(_$MahasiswaModelImpl value,
          $Res Function(_$MahasiswaModelImpl) then) =
      __$$MahasiswaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'dosen_pa_id') int? dosenPaId,
      String nim,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      int angkatan,
      String email,
      @JsonKey(name: 'no_telp') String? noTelp,
      String? alamat,
      @JsonKey(name: 'status_mahasiswa') String statusMahasiswa,
      @JsonKey(name: 'ipk_kumulatif') double? ipkKumulatif,
      @JsonKey(name: 'total_sks_lulus') int? totalSksLulus,
      @JsonKey(name: 'nama_prodi') String? namaProdi,
      @JsonKey(name: 'nama_dosen_pa') String? namaDosenPa,
      @JsonKey(name: 'foto_url') String? fotoUrl});
}

/// @nodoc
class __$$MahasiswaModelImplCopyWithImpl<$Res>
    extends _$MahasiswaModelCopyWithImpl<$Res, _$MahasiswaModelImpl>
    implements _$$MahasiswaModelImplCopyWith<$Res> {
  __$$MahasiswaModelImplCopyWithImpl(
      _$MahasiswaModelImpl _value, $Res Function(_$MahasiswaModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mahasiswaId = null,
    Object? prodiId = null,
    Object? dosenPaId = freezed,
    Object? nim = null,
    Object? namaMahasiswa = null,
    Object? angkatan = null,
    Object? email = null,
    Object? noTelp = freezed,
    Object? alamat = freezed,
    Object? statusMahasiswa = null,
    Object? ipkKumulatif = freezed,
    Object? totalSksLulus = freezed,
    Object? namaProdi = freezed,
    Object? namaDosenPa = freezed,
    Object? fotoUrl = freezed,
  }) {
    return _then(_$MahasiswaModelImpl(
      mahasiswaId: null == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int,
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
      dosenPaId: freezed == dosenPaId
          ? _value.dosenPaId
          : dosenPaId // ignore: cast_nullable_to_non_nullable
              as int?,
      nim: null == nim
          ? _value.nim
          : nim // ignore: cast_nullable_to_non_nullable
              as String,
      namaMahasiswa: null == namaMahasiswa
          ? _value.namaMahasiswa
          : namaMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
      angkatan: null == angkatan
          ? _value.angkatan
          : angkatan // ignore: cast_nullable_to_non_nullable
              as int,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      noTelp: freezed == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String?,
      alamat: freezed == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as String?,
      statusMahasiswa: null == statusMahasiswa
          ? _value.statusMahasiswa
          : statusMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
      ipkKumulatif: freezed == ipkKumulatif
          ? _value.ipkKumulatif
          : ipkKumulatif // ignore: cast_nullable_to_non_nullable
              as double?,
      totalSksLulus: freezed == totalSksLulus
          ? _value.totalSksLulus
          : totalSksLulus // ignore: cast_nullable_to_non_nullable
              as int?,
      namaProdi: freezed == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String?,
      namaDosenPa: freezed == namaDosenPa
          ? _value.namaDosenPa
          : namaDosenPa // ignore: cast_nullable_to_non_nullable
              as String?,
      fotoUrl: freezed == fotoUrl
          ? _value.fotoUrl
          : fotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MahasiswaModelImpl extends _MahasiswaModel {
  const _$MahasiswaModelImpl(
      {@JsonKey(name: 'mahasiswa_id') required this.mahasiswaId,
      @JsonKey(name: 'prodi_id') required this.prodiId,
      @JsonKey(name: 'dosen_pa_id') this.dosenPaId,
      required this.nim,
      @JsonKey(name: 'nama_mahasiswa') required this.namaMahasiswa,
      required this.angkatan,
      required this.email,
      @JsonKey(name: 'no_telp') this.noTelp,
      this.alamat,
      @JsonKey(name: 'status_mahasiswa') required this.statusMahasiswa,
      @JsonKey(name: 'ipk_kumulatif') this.ipkKumulatif,
      @JsonKey(name: 'total_sks_lulus') this.totalSksLulus,
      @JsonKey(name: 'nama_prodi') this.namaProdi,
      @JsonKey(name: 'nama_dosen_pa') this.namaDosenPa,
      @JsonKey(name: 'foto_url') this.fotoUrl})
      : super._();

  factory _$MahasiswaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MahasiswaModelImplFromJson(json);

  @override
  @JsonKey(name: 'mahasiswa_id')
  final int mahasiswaId;
  @override
  @JsonKey(name: 'prodi_id')
  final int prodiId;
  @override
  @JsonKey(name: 'dosen_pa_id')
  final int? dosenPaId;
  @override
  final String nim;
  @override
  @JsonKey(name: 'nama_mahasiswa')
  final String namaMahasiswa;
  @override
  final int angkatan;
  @override
  final String email;
  @override
  @JsonKey(name: 'no_telp')
  final String? noTelp;
  @override
  final String? alamat;
  @override
  @JsonKey(name: 'status_mahasiswa')
  final String statusMahasiswa;
  @override
  @JsonKey(name: 'ipk_kumulatif')
  final double? ipkKumulatif;
  @override
  @JsonKey(name: 'total_sks_lulus')
  final int? totalSksLulus;
  @override
  @JsonKey(name: 'nama_prodi')
  final String? namaProdi;
  @override
  @JsonKey(name: 'nama_dosen_pa')
  final String? namaDosenPa;
  @override
  @JsonKey(name: 'foto_url')
  final String? fotoUrl;

  @override
  String toString() {
    return 'MahasiswaModel(mahasiswaId: $mahasiswaId, prodiId: $prodiId, dosenPaId: $dosenPaId, nim: $nim, namaMahasiswa: $namaMahasiswa, angkatan: $angkatan, email: $email, noTelp: $noTelp, alamat: $alamat, statusMahasiswa: $statusMahasiswa, ipkKumulatif: $ipkKumulatif, totalSksLulus: $totalSksLulus, namaProdi: $namaProdi, namaDosenPa: $namaDosenPa, fotoUrl: $fotoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MahasiswaModelImpl &&
            (identical(other.mahasiswaId, mahasiswaId) ||
                other.mahasiswaId == mahasiswaId) &&
            (identical(other.prodiId, prodiId) || other.prodiId == prodiId) &&
            (identical(other.dosenPaId, dosenPaId) ||
                other.dosenPaId == dosenPaId) &&
            (identical(other.nim, nim) || other.nim == nim) &&
            (identical(other.namaMahasiswa, namaMahasiswa) ||
                other.namaMahasiswa == namaMahasiswa) &&
            (identical(other.angkatan, angkatan) ||
                other.angkatan == angkatan) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.noTelp, noTelp) || other.noTelp == noTelp) &&
            (identical(other.alamat, alamat) || other.alamat == alamat) &&
            (identical(other.statusMahasiswa, statusMahasiswa) ||
                other.statusMahasiswa == statusMahasiswa) &&
            (identical(other.ipkKumulatif, ipkKumulatif) ||
                other.ipkKumulatif == ipkKumulatif) &&
            (identical(other.totalSksLulus, totalSksLulus) ||
                other.totalSksLulus == totalSksLulus) &&
            (identical(other.namaProdi, namaProdi) ||
                other.namaProdi == namaProdi) &&
            (identical(other.namaDosenPa, namaDosenPa) ||
                other.namaDosenPa == namaDosenPa) &&
            (identical(other.fotoUrl, fotoUrl) || other.fotoUrl == fotoUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      mahasiswaId,
      prodiId,
      dosenPaId,
      nim,
      namaMahasiswa,
      angkatan,
      email,
      noTelp,
      alamat,
      statusMahasiswa,
      ipkKumulatif,
      totalSksLulus,
      namaProdi,
      namaDosenPa,
      fotoUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MahasiswaModelImplCopyWith<_$MahasiswaModelImpl> get copyWith =>
      __$$MahasiswaModelImplCopyWithImpl<_$MahasiswaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MahasiswaModelImplToJson(
      this,
    );
  }
}

abstract class _MahasiswaModel extends MahasiswaModel {
  const factory _MahasiswaModel(
      {@JsonKey(name: 'mahasiswa_id') required final int mahasiswaId,
      @JsonKey(name: 'prodi_id') required final int prodiId,
      @JsonKey(name: 'dosen_pa_id') final int? dosenPaId,
      required final String nim,
      @JsonKey(name: 'nama_mahasiswa') required final String namaMahasiswa,
      required final int angkatan,
      required final String email,
      @JsonKey(name: 'no_telp') final String? noTelp,
      final String? alamat,
      @JsonKey(name: 'status_mahasiswa') required final String statusMahasiswa,
      @JsonKey(name: 'ipk_kumulatif') final double? ipkKumulatif,
      @JsonKey(name: 'total_sks_lulus') final int? totalSksLulus,
      @JsonKey(name: 'nama_prodi') final String? namaProdi,
      @JsonKey(name: 'nama_dosen_pa') final String? namaDosenPa,
      @JsonKey(name: 'foto_url') final String? fotoUrl}) = _$MahasiswaModelImpl;
  const _MahasiswaModel._() : super._();

  factory _MahasiswaModel.fromJson(Map<String, dynamic> json) =
      _$MahasiswaModelImpl.fromJson;

  @override
  @JsonKey(name: 'mahasiswa_id')
  int get mahasiswaId;
  @override
  @JsonKey(name: 'prodi_id')
  int get prodiId;
  @override
  @JsonKey(name: 'dosen_pa_id')
  int? get dosenPaId;
  @override
  String get nim;
  @override
  @JsonKey(name: 'nama_mahasiswa')
  String get namaMahasiswa;
  @override
  int get angkatan;
  @override
  String get email;
  @override
  @JsonKey(name: 'no_telp')
  String? get noTelp;
  @override
  String? get alamat;
  @override
  @JsonKey(name: 'status_mahasiswa')
  String get statusMahasiswa;
  @override
  @JsonKey(name: 'ipk_kumulatif')
  double? get ipkKumulatif;
  @override
  @JsonKey(name: 'total_sks_lulus')
  int? get totalSksLulus;
  @override
  @JsonKey(name: 'nama_prodi')
  String? get namaProdi;
  @override
  @JsonKey(name: 'nama_dosen_pa')
  String? get namaDosenPa;
  @override
  @JsonKey(name: 'foto_url')
  String? get fotoUrl;
  @override
  @JsonKey(ignore: true)
  _$$MahasiswaModelImplCopyWith<_$MahasiswaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MahasiswaResponse _$MahasiswaResponseFromJson(Map<String, dynamic> json) {
  return _MahasiswaResponse.fromJson(json);
}

/// @nodoc
mixin _$MahasiswaResponse {
  List<MahasiswaModel> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  PaginationMeta? get pagination => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MahasiswaResponseCopyWith<MahasiswaResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MahasiswaResponseCopyWith<$Res> {
  factory $MahasiswaResponseCopyWith(
          MahasiswaResponse value, $Res Function(MahasiswaResponse) then) =
      _$MahasiswaResponseCopyWithImpl<$Res, MahasiswaResponse>;
  @useResult
  $Res call(
      {List<MahasiswaModel> data, String message, PaginationMeta? pagination});
}

/// @nodoc
class _$MahasiswaResponseCopyWithImpl<$Res, $Val extends MahasiswaResponse>
    implements $MahasiswaResponseCopyWith<$Res> {
  _$MahasiswaResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
    Object? pagination = freezed,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<MahasiswaModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as PaginationMeta?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MahasiswaResponseImplCopyWith<$Res>
    implements $MahasiswaResponseCopyWith<$Res> {
  factory _$$MahasiswaResponseImplCopyWith(_$MahasiswaResponseImpl value,
          $Res Function(_$MahasiswaResponseImpl) then) =
      __$$MahasiswaResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<MahasiswaModel> data, String message, PaginationMeta? pagination});
}

/// @nodoc
class __$$MahasiswaResponseImplCopyWithImpl<$Res>
    extends _$MahasiswaResponseCopyWithImpl<$Res, _$MahasiswaResponseImpl>
    implements _$$MahasiswaResponseImplCopyWith<$Res> {
  __$$MahasiswaResponseImplCopyWithImpl(_$MahasiswaResponseImpl _value,
      $Res Function(_$MahasiswaResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
    Object? pagination = freezed,
  }) {
    return _then(_$MahasiswaResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<MahasiswaModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as PaginationMeta?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MahasiswaResponseImpl implements _MahasiswaResponse {
  const _$MahasiswaResponseImpl(
      {final List<MahasiswaModel> data = const [],
      required this.message,
      this.pagination})
      : _data = data;

  factory _$MahasiswaResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MahasiswaResponseImplFromJson(json);

  final List<MahasiswaModel> _data;
  @override
  @JsonKey()
  List<MahasiswaModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final String message;
  @override
  final PaginationMeta? pagination;

  @override
  String toString() {
    return 'MahasiswaResponse(data: $data, message: $message, pagination: $pagination)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MahasiswaResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_data), message, pagination);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MahasiswaResponseImplCopyWith<_$MahasiswaResponseImpl> get copyWith =>
      __$$MahasiswaResponseImplCopyWithImpl<_$MahasiswaResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MahasiswaResponseImplToJson(
      this,
    );
  }
}

abstract class _MahasiswaResponse implements MahasiswaResponse {
  const factory _MahasiswaResponse(
      {final List<MahasiswaModel> data,
      required final String message,
      final PaginationMeta? pagination}) = _$MahasiswaResponseImpl;

  factory _MahasiswaResponse.fromJson(Map<String, dynamic> json) =
      _$MahasiswaResponseImpl.fromJson;

  @override
  List<MahasiswaModel> get data;
  @override
  String get message;
  @override
  PaginationMeta? get pagination;
  @override
  @JsonKey(ignore: true)
  _$$MahasiswaResponseImplCopyWith<_$MahasiswaResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SingleMahasiswaResponse _$SingleMahasiswaResponseFromJson(
    Map<String, dynamic> json) {
  return _SingleMahasiswaResponse.fromJson(json);
}

/// @nodoc
mixin _$SingleMahasiswaResponse {
  MahasiswaModel get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SingleMahasiswaResponseCopyWith<SingleMahasiswaResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SingleMahasiswaResponseCopyWith<$Res> {
  factory $SingleMahasiswaResponseCopyWith(SingleMahasiswaResponse value,
          $Res Function(SingleMahasiswaResponse) then) =
      _$SingleMahasiswaResponseCopyWithImpl<$Res, SingleMahasiswaResponse>;
  @useResult
  $Res call({MahasiswaModel data, String message});

  $MahasiswaModelCopyWith<$Res> get data;
}

/// @nodoc
class _$SingleMahasiswaResponseCopyWithImpl<$Res,
        $Val extends SingleMahasiswaResponse>
    implements $SingleMahasiswaResponseCopyWith<$Res> {
  _$SingleMahasiswaResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as MahasiswaModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MahasiswaModelCopyWith<$Res> get data {
    return $MahasiswaModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SingleMahasiswaResponseImplCopyWith<$Res>
    implements $SingleMahasiswaResponseCopyWith<$Res> {
  factory _$$SingleMahasiswaResponseImplCopyWith(
          _$SingleMahasiswaResponseImpl value,
          $Res Function(_$SingleMahasiswaResponseImpl) then) =
      __$$SingleMahasiswaResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({MahasiswaModel data, String message});

  @override
  $MahasiswaModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$SingleMahasiswaResponseImplCopyWithImpl<$Res>
    extends _$SingleMahasiswaResponseCopyWithImpl<$Res,
        _$SingleMahasiswaResponseImpl>
    implements _$$SingleMahasiswaResponseImplCopyWith<$Res> {
  __$$SingleMahasiswaResponseImplCopyWithImpl(
      _$SingleMahasiswaResponseImpl _value,
      $Res Function(_$SingleMahasiswaResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$SingleMahasiswaResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as MahasiswaModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SingleMahasiswaResponseImpl implements _SingleMahasiswaResponse {
  const _$SingleMahasiswaResponseImpl(
      {required this.data, required this.message});

  factory _$SingleMahasiswaResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SingleMahasiswaResponseImplFromJson(json);

  @override
  final MahasiswaModel data;
  @override
  final String message;

  @override
  String toString() {
    return 'SingleMahasiswaResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SingleMahasiswaResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SingleMahasiswaResponseImplCopyWith<_$SingleMahasiswaResponseImpl>
      get copyWith => __$$SingleMahasiswaResponseImplCopyWithImpl<
          _$SingleMahasiswaResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SingleMahasiswaResponseImplToJson(
      this,
    );
  }
}

abstract class _SingleMahasiswaResponse implements SingleMahasiswaResponse {
  const factory _SingleMahasiswaResponse(
      {required final MahasiswaModel data,
      required final String message}) = _$SingleMahasiswaResponseImpl;

  factory _SingleMahasiswaResponse.fromJson(Map<String, dynamic> json) =
      _$SingleMahasiswaResponseImpl.fromJson;

  @override
  MahasiswaModel get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$SingleMahasiswaResponseImplCopyWith<_$SingleMahasiswaResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
