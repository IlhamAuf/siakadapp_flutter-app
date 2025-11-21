// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tahun_akademik_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TahunAkademikRequest _$TahunAkademikRequestFromJson(Map<String, dynamic> json) {
  return _TahunAkademikRequest.fromJson(json);
}

/// @nodoc
mixin _$TahunAkademikRequest {
  @JsonKey(name: 'kode_tahun')
  String get kodeTahun => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_tahun')
  String get namaTahun => throw _privateConstructorUsedError;
  String get semester => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_krs')
  String get statusKrs => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_penilaian')
  String get statusPenilaian => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TahunAkademikRequestCopyWith<TahunAkademikRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TahunAkademikRequestCopyWith<$Res> {
  factory $TahunAkademikRequestCopyWith(TahunAkademikRequest value,
          $Res Function(TahunAkademikRequest) then) =
      _$TahunAkademikRequestCopyWithImpl<$Res, TahunAkademikRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'kode_tahun') String kodeTahun,
      @JsonKey(name: 'nama_tahun') String namaTahun,
      String semester,
      @JsonKey(name: 'status_krs') String statusKrs,
      @JsonKey(name: 'status_penilaian') String statusPenilaian});
}

/// @nodoc
class _$TahunAkademikRequestCopyWithImpl<$Res,
        $Val extends TahunAkademikRequest>
    implements $TahunAkademikRequestCopyWith<$Res> {
  _$TahunAkademikRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kodeTahun = null,
    Object? namaTahun = null,
    Object? semester = null,
    Object? statusKrs = null,
    Object? statusPenilaian = null,
  }) {
    return _then(_value.copyWith(
      kodeTahun: null == kodeTahun
          ? _value.kodeTahun
          : kodeTahun // ignore: cast_nullable_to_non_nullable
              as String,
      namaTahun: null == namaTahun
          ? _value.namaTahun
          : namaTahun // ignore: cast_nullable_to_non_nullable
              as String,
      semester: null == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String,
      statusKrs: null == statusKrs
          ? _value.statusKrs
          : statusKrs // ignore: cast_nullable_to_non_nullable
              as String,
      statusPenilaian: null == statusPenilaian
          ? _value.statusPenilaian
          : statusPenilaian // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TahunAkademikRequestImplCopyWith<$Res>
    implements $TahunAkademikRequestCopyWith<$Res> {
  factory _$$TahunAkademikRequestImplCopyWith(_$TahunAkademikRequestImpl value,
          $Res Function(_$TahunAkademikRequestImpl) then) =
      __$$TahunAkademikRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'kode_tahun') String kodeTahun,
      @JsonKey(name: 'nama_tahun') String namaTahun,
      String semester,
      @JsonKey(name: 'status_krs') String statusKrs,
      @JsonKey(name: 'status_penilaian') String statusPenilaian});
}

/// @nodoc
class __$$TahunAkademikRequestImplCopyWithImpl<$Res>
    extends _$TahunAkademikRequestCopyWithImpl<$Res, _$TahunAkademikRequestImpl>
    implements _$$TahunAkademikRequestImplCopyWith<$Res> {
  __$$TahunAkademikRequestImplCopyWithImpl(_$TahunAkademikRequestImpl _value,
      $Res Function(_$TahunAkademikRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kodeTahun = null,
    Object? namaTahun = null,
    Object? semester = null,
    Object? statusKrs = null,
    Object? statusPenilaian = null,
  }) {
    return _then(_$TahunAkademikRequestImpl(
      kodeTahun: null == kodeTahun
          ? _value.kodeTahun
          : kodeTahun // ignore: cast_nullable_to_non_nullable
              as String,
      namaTahun: null == namaTahun
          ? _value.namaTahun
          : namaTahun // ignore: cast_nullable_to_non_nullable
              as String,
      semester: null == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String,
      statusKrs: null == statusKrs
          ? _value.statusKrs
          : statusKrs // ignore: cast_nullable_to_non_nullable
              as String,
      statusPenilaian: null == statusPenilaian
          ? _value.statusPenilaian
          : statusPenilaian // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TahunAkademikRequestImpl implements _TahunAkademikRequest {
  const _$TahunAkademikRequestImpl(
      {@JsonKey(name: 'kode_tahun') required this.kodeTahun,
      @JsonKey(name: 'nama_tahun') required this.namaTahun,
      required this.semester,
      @JsonKey(name: 'status_krs') required this.statusKrs,
      @JsonKey(name: 'status_penilaian') required this.statusPenilaian});

  factory _$TahunAkademikRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TahunAkademikRequestImplFromJson(json);

  @override
  @JsonKey(name: 'kode_tahun')
  final String kodeTahun;
  @override
  @JsonKey(name: 'nama_tahun')
  final String namaTahun;
  @override
  final String semester;
  @override
  @JsonKey(name: 'status_krs')
  final String statusKrs;
  @override
  @JsonKey(name: 'status_penilaian')
  final String statusPenilaian;

  @override
  String toString() {
    return 'TahunAkademikRequest(kodeTahun: $kodeTahun, namaTahun: $namaTahun, semester: $semester, statusKrs: $statusKrs, statusPenilaian: $statusPenilaian)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TahunAkademikRequestImpl &&
            (identical(other.kodeTahun, kodeTahun) ||
                other.kodeTahun == kodeTahun) &&
            (identical(other.namaTahun, namaTahun) ||
                other.namaTahun == namaTahun) &&
            (identical(other.semester, semester) ||
                other.semester == semester) &&
            (identical(other.statusKrs, statusKrs) ||
                other.statusKrs == statusKrs) &&
            (identical(other.statusPenilaian, statusPenilaian) ||
                other.statusPenilaian == statusPenilaian));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, kodeTahun, namaTahun, semester, statusKrs, statusPenilaian);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TahunAkademikRequestImplCopyWith<_$TahunAkademikRequestImpl>
      get copyWith =>
          __$$TahunAkademikRequestImplCopyWithImpl<_$TahunAkademikRequestImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TahunAkademikRequestImplToJson(
      this,
    );
  }
}

abstract class _TahunAkademikRequest implements TahunAkademikRequest {
  const factory _TahunAkademikRequest(
      {@JsonKey(name: 'kode_tahun') required final String kodeTahun,
      @JsonKey(name: 'nama_tahun') required final String namaTahun,
      required final String semester,
      @JsonKey(name: 'status_krs') required final String statusKrs,
      @JsonKey(name: 'status_penilaian')
      required final String statusPenilaian}) = _$TahunAkademikRequestImpl;

  factory _TahunAkademikRequest.fromJson(Map<String, dynamic> json) =
      _$TahunAkademikRequestImpl.fromJson;

  @override
  @JsonKey(name: 'kode_tahun')
  String get kodeTahun;
  @override
  @JsonKey(name: 'nama_tahun')
  String get namaTahun;
  @override
  String get semester;
  @override
  @JsonKey(name: 'status_krs')
  String get statusKrs;
  @override
  @JsonKey(name: 'status_penilaian')
  String get statusPenilaian;
  @override
  @JsonKey(ignore: true)
  _$$TahunAkademikRequestImplCopyWith<_$TahunAkademikRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
