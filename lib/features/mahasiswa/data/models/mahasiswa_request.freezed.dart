// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mahasiswa_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MahasiswaRequest _$MahasiswaRequestFromJson(Map<String, dynamic> json) {
  return _MahasiswaRequest.fromJson(json);
}

/// @nodoc
mixin _$MahasiswaRequest {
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
  String get noTelp => throw _privateConstructorUsedError;
  String get alamat => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_mahasiswa')
  String get statusMahasiswa => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MahasiswaRequestCopyWith<MahasiswaRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MahasiswaRequestCopyWith<$Res> {
  factory $MahasiswaRequestCopyWith(
          MahasiswaRequest value, $Res Function(MahasiswaRequest) then) =
      _$MahasiswaRequestCopyWithImpl<$Res, MahasiswaRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'dosen_pa_id') int? dosenPaId,
      String nim,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      int angkatan,
      String email,
      @JsonKey(name: 'no_telp') String noTelp,
      String alamat,
      @JsonKey(name: 'status_mahasiswa') String statusMahasiswa});
}

/// @nodoc
class _$MahasiswaRequestCopyWithImpl<$Res, $Val extends MahasiswaRequest>
    implements $MahasiswaRequestCopyWith<$Res> {
  _$MahasiswaRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? dosenPaId = freezed,
    Object? nim = null,
    Object? namaMahasiswa = null,
    Object? angkatan = null,
    Object? email = null,
    Object? noTelp = null,
    Object? alamat = null,
    Object? statusMahasiswa = null,
  }) {
    return _then(_value.copyWith(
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
      noTelp: null == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String,
      alamat: null == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as String,
      statusMahasiswa: null == statusMahasiswa
          ? _value.statusMahasiswa
          : statusMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MahasiswaRequestImplCopyWith<$Res>
    implements $MahasiswaRequestCopyWith<$Res> {
  factory _$$MahasiswaRequestImplCopyWith(_$MahasiswaRequestImpl value,
          $Res Function(_$MahasiswaRequestImpl) then) =
      __$$MahasiswaRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'dosen_pa_id') int? dosenPaId,
      String nim,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      int angkatan,
      String email,
      @JsonKey(name: 'no_telp') String noTelp,
      String alamat,
      @JsonKey(name: 'status_mahasiswa') String statusMahasiswa});
}

/// @nodoc
class __$$MahasiswaRequestImplCopyWithImpl<$Res>
    extends _$MahasiswaRequestCopyWithImpl<$Res, _$MahasiswaRequestImpl>
    implements _$$MahasiswaRequestImplCopyWith<$Res> {
  __$$MahasiswaRequestImplCopyWithImpl(_$MahasiswaRequestImpl _value,
      $Res Function(_$MahasiswaRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? dosenPaId = freezed,
    Object? nim = null,
    Object? namaMahasiswa = null,
    Object? angkatan = null,
    Object? email = null,
    Object? noTelp = null,
    Object? alamat = null,
    Object? statusMahasiswa = null,
  }) {
    return _then(_$MahasiswaRequestImpl(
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
      noTelp: null == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String,
      alamat: null == alamat
          ? _value.alamat
          : alamat // ignore: cast_nullable_to_non_nullable
              as String,
      statusMahasiswa: null == statusMahasiswa
          ? _value.statusMahasiswa
          : statusMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MahasiswaRequestImpl implements _MahasiswaRequest {
  const _$MahasiswaRequestImpl(
      {@JsonKey(name: 'prodi_id') required this.prodiId,
      @JsonKey(name: 'dosen_pa_id') this.dosenPaId,
      required this.nim,
      @JsonKey(name: 'nama_mahasiswa') required this.namaMahasiswa,
      required this.angkatan,
      required this.email,
      @JsonKey(name: 'no_telp') required this.noTelp,
      required this.alamat,
      @JsonKey(name: 'status_mahasiswa') required this.statusMahasiswa});

  factory _$MahasiswaRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$MahasiswaRequestImplFromJson(json);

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
  final String noTelp;
  @override
  final String alamat;
  @override
  @JsonKey(name: 'status_mahasiswa')
  final String statusMahasiswa;

  @override
  String toString() {
    return 'MahasiswaRequest(prodiId: $prodiId, dosenPaId: $dosenPaId, nim: $nim, namaMahasiswa: $namaMahasiswa, angkatan: $angkatan, email: $email, noTelp: $noTelp, alamat: $alamat, statusMahasiswa: $statusMahasiswa)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MahasiswaRequestImpl &&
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
                other.statusMahasiswa == statusMahasiswa));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, prodiId, dosenPaId, nim,
      namaMahasiswa, angkatan, email, noTelp, alamat, statusMahasiswa);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MahasiswaRequestImplCopyWith<_$MahasiswaRequestImpl> get copyWith =>
      __$$MahasiswaRequestImplCopyWithImpl<_$MahasiswaRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MahasiswaRequestImplToJson(
      this,
    );
  }
}

abstract class _MahasiswaRequest implements MahasiswaRequest {
  const factory _MahasiswaRequest(
      {@JsonKey(name: 'prodi_id') required final int prodiId,
      @JsonKey(name: 'dosen_pa_id') final int? dosenPaId,
      required final String nim,
      @JsonKey(name: 'nama_mahasiswa') required final String namaMahasiswa,
      required final int angkatan,
      required final String email,
      @JsonKey(name: 'no_telp') required final String noTelp,
      required final String alamat,
      @JsonKey(name: 'status_mahasiswa')
      required final String statusMahasiswa}) = _$MahasiswaRequestImpl;

  factory _MahasiswaRequest.fromJson(Map<String, dynamic> json) =
      _$MahasiswaRequestImpl.fromJson;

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
  String get noTelp;
  @override
  String get alamat;
  @override
  @JsonKey(name: 'status_mahasiswa')
  String get statusMahasiswa;
  @override
  @JsonKey(ignore: true)
  _$$MahasiswaRequestImplCopyWith<_$MahasiswaRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
