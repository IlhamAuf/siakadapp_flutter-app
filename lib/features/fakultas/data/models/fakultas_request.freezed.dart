// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fakultas_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FakultasRequest _$FakultasRequestFromJson(Map<String, dynamic> json) {
  return _FakultasRequest.fromJson(json);
}

/// @nodoc
mixin _$FakultasRequest {
  @JsonKey(name: 'kode_fakultas')
  String get kodeFakultas => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_fakultas')
  String get namaFakultas => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FakultasRequestCopyWith<FakultasRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FakultasRequestCopyWith<$Res> {
  factory $FakultasRequestCopyWith(
          FakultasRequest value, $Res Function(FakultasRequest) then) =
      _$FakultasRequestCopyWithImpl<$Res, FakultasRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'kode_fakultas') String kodeFakultas,
      @JsonKey(name: 'nama_fakultas') String namaFakultas});
}

/// @nodoc
class _$FakultasRequestCopyWithImpl<$Res, $Val extends FakultasRequest>
    implements $FakultasRequestCopyWith<$Res> {
  _$FakultasRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kodeFakultas = null,
    Object? namaFakultas = null,
  }) {
    return _then(_value.copyWith(
      kodeFakultas: null == kodeFakultas
          ? _value.kodeFakultas
          : kodeFakultas // ignore: cast_nullable_to_non_nullable
              as String,
      namaFakultas: null == namaFakultas
          ? _value.namaFakultas
          : namaFakultas // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FakultasRequestImplCopyWith<$Res>
    implements $FakultasRequestCopyWith<$Res> {
  factory _$$FakultasRequestImplCopyWith(_$FakultasRequestImpl value,
          $Res Function(_$FakultasRequestImpl) then) =
      __$$FakultasRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'kode_fakultas') String kodeFakultas,
      @JsonKey(name: 'nama_fakultas') String namaFakultas});
}

/// @nodoc
class __$$FakultasRequestImplCopyWithImpl<$Res>
    extends _$FakultasRequestCopyWithImpl<$Res, _$FakultasRequestImpl>
    implements _$$FakultasRequestImplCopyWith<$Res> {
  __$$FakultasRequestImplCopyWithImpl(
      _$FakultasRequestImpl _value, $Res Function(_$FakultasRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kodeFakultas = null,
    Object? namaFakultas = null,
  }) {
    return _then(_$FakultasRequestImpl(
      kodeFakultas: null == kodeFakultas
          ? _value.kodeFakultas
          : kodeFakultas // ignore: cast_nullable_to_non_nullable
              as String,
      namaFakultas: null == namaFakultas
          ? _value.namaFakultas
          : namaFakultas // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FakultasRequestImpl implements _FakultasRequest {
  const _$FakultasRequestImpl(
      {@JsonKey(name: 'kode_fakultas') required this.kodeFakultas,
      @JsonKey(name: 'nama_fakultas') required this.namaFakultas});

  factory _$FakultasRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$FakultasRequestImplFromJson(json);

  @override
  @JsonKey(name: 'kode_fakultas')
  final String kodeFakultas;
  @override
  @JsonKey(name: 'nama_fakultas')
  final String namaFakultas;

  @override
  String toString() {
    return 'FakultasRequest(kodeFakultas: $kodeFakultas, namaFakultas: $namaFakultas)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FakultasRequestImpl &&
            (identical(other.kodeFakultas, kodeFakultas) ||
                other.kodeFakultas == kodeFakultas) &&
            (identical(other.namaFakultas, namaFakultas) ||
                other.namaFakultas == namaFakultas));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, kodeFakultas, namaFakultas);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FakultasRequestImplCopyWith<_$FakultasRequestImpl> get copyWith =>
      __$$FakultasRequestImplCopyWithImpl<_$FakultasRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FakultasRequestImplToJson(
      this,
    );
  }
}

abstract class _FakultasRequest implements FakultasRequest {
  const factory _FakultasRequest(
          {@JsonKey(name: 'kode_fakultas') required final String kodeFakultas,
          @JsonKey(name: 'nama_fakultas') required final String namaFakultas}) =
      _$FakultasRequestImpl;

  factory _FakultasRequest.fromJson(Map<String, dynamic> json) =
      _$FakultasRequestImpl.fromJson;

  @override
  @JsonKey(name: 'kode_fakultas')
  String get kodeFakultas;
  @override
  @JsonKey(name: 'nama_fakultas')
  String get namaFakultas;
  @override
  @JsonKey(ignore: true)
  _$$FakultasRequestImplCopyWith<_$FakultasRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
