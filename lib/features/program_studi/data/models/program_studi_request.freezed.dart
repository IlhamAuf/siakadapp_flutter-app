// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program_studi_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProgramStudiRequest _$ProgramStudiRequestFromJson(Map<String, dynamic> json) {
  return _ProgramStudiRequest.fromJson(json);
}

/// @nodoc
mixin _$ProgramStudiRequest {
  @JsonKey(name: 'fakultas_id')
  int get fakultasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_prodi')
  String get kodeProdi => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_prodi')
  String get namaProdi => throw _privateConstructorUsedError;
  String get jenjang => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProgramStudiRequestCopyWith<ProgramStudiRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgramStudiRequestCopyWith<$Res> {
  factory $ProgramStudiRequestCopyWith(
          ProgramStudiRequest value, $Res Function(ProgramStudiRequest) then) =
      _$ProgramStudiRequestCopyWithImpl<$Res, ProgramStudiRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'fakultas_id') int fakultasId,
      @JsonKey(name: 'kode_prodi') String kodeProdi,
      @JsonKey(name: 'nama_prodi') String namaProdi,
      String jenjang});
}

/// @nodoc
class _$ProgramStudiRequestCopyWithImpl<$Res, $Val extends ProgramStudiRequest>
    implements $ProgramStudiRequestCopyWith<$Res> {
  _$ProgramStudiRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fakultasId = null,
    Object? kodeProdi = null,
    Object? namaProdi = null,
    Object? jenjang = null,
  }) {
    return _then(_value.copyWith(
      fakultasId: null == fakultasId
          ? _value.fakultasId
          : fakultasId // ignore: cast_nullable_to_non_nullable
              as int,
      kodeProdi: null == kodeProdi
          ? _value.kodeProdi
          : kodeProdi // ignore: cast_nullable_to_non_nullable
              as String,
      namaProdi: null == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String,
      jenjang: null == jenjang
          ? _value.jenjang
          : jenjang // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProgramStudiRequestImplCopyWith<$Res>
    implements $ProgramStudiRequestCopyWith<$Res> {
  factory _$$ProgramStudiRequestImplCopyWith(_$ProgramStudiRequestImpl value,
          $Res Function(_$ProgramStudiRequestImpl) then) =
      __$$ProgramStudiRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'fakultas_id') int fakultasId,
      @JsonKey(name: 'kode_prodi') String kodeProdi,
      @JsonKey(name: 'nama_prodi') String namaProdi,
      String jenjang});
}

/// @nodoc
class __$$ProgramStudiRequestImplCopyWithImpl<$Res>
    extends _$ProgramStudiRequestCopyWithImpl<$Res, _$ProgramStudiRequestImpl>
    implements _$$ProgramStudiRequestImplCopyWith<$Res> {
  __$$ProgramStudiRequestImplCopyWithImpl(_$ProgramStudiRequestImpl _value,
      $Res Function(_$ProgramStudiRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fakultasId = null,
    Object? kodeProdi = null,
    Object? namaProdi = null,
    Object? jenjang = null,
  }) {
    return _then(_$ProgramStudiRequestImpl(
      fakultasId: null == fakultasId
          ? _value.fakultasId
          : fakultasId // ignore: cast_nullable_to_non_nullable
              as int,
      kodeProdi: null == kodeProdi
          ? _value.kodeProdi
          : kodeProdi // ignore: cast_nullable_to_non_nullable
              as String,
      namaProdi: null == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String,
      jenjang: null == jenjang
          ? _value.jenjang
          : jenjang // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgramStudiRequestImpl implements _ProgramStudiRequest {
  const _$ProgramStudiRequestImpl(
      {@JsonKey(name: 'fakultas_id') required this.fakultasId,
      @JsonKey(name: 'kode_prodi') required this.kodeProdi,
      @JsonKey(name: 'nama_prodi') required this.namaProdi,
      required this.jenjang});

  factory _$ProgramStudiRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgramStudiRequestImplFromJson(json);

  @override
  @JsonKey(name: 'fakultas_id')
  final int fakultasId;
  @override
  @JsonKey(name: 'kode_prodi')
  final String kodeProdi;
  @override
  @JsonKey(name: 'nama_prodi')
  final String namaProdi;
  @override
  final String jenjang;

  @override
  String toString() {
    return 'ProgramStudiRequest(fakultasId: $fakultasId, kodeProdi: $kodeProdi, namaProdi: $namaProdi, jenjang: $jenjang)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgramStudiRequestImpl &&
            (identical(other.fakultasId, fakultasId) ||
                other.fakultasId == fakultasId) &&
            (identical(other.kodeProdi, kodeProdi) ||
                other.kodeProdi == kodeProdi) &&
            (identical(other.namaProdi, namaProdi) ||
                other.namaProdi == namaProdi) &&
            (identical(other.jenjang, jenjang) || other.jenjang == jenjang));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fakultasId, kodeProdi, namaProdi, jenjang);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgramStudiRequestImplCopyWith<_$ProgramStudiRequestImpl> get copyWith =>
      __$$ProgramStudiRequestImplCopyWithImpl<_$ProgramStudiRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgramStudiRequestImplToJson(
      this,
    );
  }
}

abstract class _ProgramStudiRequest implements ProgramStudiRequest {
  const factory _ProgramStudiRequest(
      {@JsonKey(name: 'fakultas_id') required final int fakultasId,
      @JsonKey(name: 'kode_prodi') required final String kodeProdi,
      @JsonKey(name: 'nama_prodi') required final String namaProdi,
      required final String jenjang}) = _$ProgramStudiRequestImpl;

  factory _ProgramStudiRequest.fromJson(Map<String, dynamic> json) =
      _$ProgramStudiRequestImpl.fromJson;

  @override
  @JsonKey(name: 'fakultas_id')
  int get fakultasId;
  @override
  @JsonKey(name: 'kode_prodi')
  String get kodeProdi;
  @override
  @JsonKey(name: 'nama_prodi')
  String get namaProdi;
  @override
  String get jenjang;
  @override
  @JsonKey(ignore: true)
  _$$ProgramStudiRequestImplCopyWith<_$ProgramStudiRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
