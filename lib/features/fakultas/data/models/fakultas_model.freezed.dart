// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fakultas_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FakultasModel _$FakultasModelFromJson(Map<String, dynamic> json) {
  return _FakultasModel.fromJson(json);
}

/// @nodoc
mixin _$FakultasModel {
  @JsonKey(name: 'fakultas_id')
  int get fakultasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_fakultas')
  String get kodeFakultas => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_fakultas')
  String get namaFakultas => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FakultasModelCopyWith<FakultasModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FakultasModelCopyWith<$Res> {
  factory $FakultasModelCopyWith(
          FakultasModel value, $Res Function(FakultasModel) then) =
      _$FakultasModelCopyWithImpl<$Res, FakultasModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'fakultas_id') int fakultasId,
      @JsonKey(name: 'kode_fakultas') String kodeFakultas,
      @JsonKey(name: 'nama_fakultas') String namaFakultas});
}

/// @nodoc
class _$FakultasModelCopyWithImpl<$Res, $Val extends FakultasModel>
    implements $FakultasModelCopyWith<$Res> {
  _$FakultasModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fakultasId = null,
    Object? kodeFakultas = null,
    Object? namaFakultas = null,
  }) {
    return _then(_value.copyWith(
      fakultasId: null == fakultasId
          ? _value.fakultasId
          : fakultasId // ignore: cast_nullable_to_non_nullable
              as int,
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
abstract class _$$FakultasModelImplCopyWith<$Res>
    implements $FakultasModelCopyWith<$Res> {
  factory _$$FakultasModelImplCopyWith(
          _$FakultasModelImpl value, $Res Function(_$FakultasModelImpl) then) =
      __$$FakultasModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'fakultas_id') int fakultasId,
      @JsonKey(name: 'kode_fakultas') String kodeFakultas,
      @JsonKey(name: 'nama_fakultas') String namaFakultas});
}

/// @nodoc
class __$$FakultasModelImplCopyWithImpl<$Res>
    extends _$FakultasModelCopyWithImpl<$Res, _$FakultasModelImpl>
    implements _$$FakultasModelImplCopyWith<$Res> {
  __$$FakultasModelImplCopyWithImpl(
      _$FakultasModelImpl _value, $Res Function(_$FakultasModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fakultasId = null,
    Object? kodeFakultas = null,
    Object? namaFakultas = null,
  }) {
    return _then(_$FakultasModelImpl(
      fakultasId: null == fakultasId
          ? _value.fakultasId
          : fakultasId // ignore: cast_nullable_to_non_nullable
              as int,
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
class _$FakultasModelImpl implements _FakultasModel {
  const _$FakultasModelImpl(
      {@JsonKey(name: 'fakultas_id') required this.fakultasId,
      @JsonKey(name: 'kode_fakultas') required this.kodeFakultas,
      @JsonKey(name: 'nama_fakultas') required this.namaFakultas});

  factory _$FakultasModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FakultasModelImplFromJson(json);

  @override
  @JsonKey(name: 'fakultas_id')
  final int fakultasId;
  @override
  @JsonKey(name: 'kode_fakultas')
  final String kodeFakultas;
  @override
  @JsonKey(name: 'nama_fakultas')
  final String namaFakultas;

  @override
  String toString() {
    return 'FakultasModel(fakultasId: $fakultasId, kodeFakultas: $kodeFakultas, namaFakultas: $namaFakultas)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FakultasModelImpl &&
            (identical(other.fakultasId, fakultasId) ||
                other.fakultasId == fakultasId) &&
            (identical(other.kodeFakultas, kodeFakultas) ||
                other.kodeFakultas == kodeFakultas) &&
            (identical(other.namaFakultas, namaFakultas) ||
                other.namaFakultas == namaFakultas));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fakultasId, kodeFakultas, namaFakultas);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FakultasModelImplCopyWith<_$FakultasModelImpl> get copyWith =>
      __$$FakultasModelImplCopyWithImpl<_$FakultasModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FakultasModelImplToJson(
      this,
    );
  }
}

abstract class _FakultasModel implements FakultasModel {
  const factory _FakultasModel(
          {@JsonKey(name: 'fakultas_id') required final int fakultasId,
          @JsonKey(name: 'kode_fakultas') required final String kodeFakultas,
          @JsonKey(name: 'nama_fakultas') required final String namaFakultas}) =
      _$FakultasModelImpl;

  factory _FakultasModel.fromJson(Map<String, dynamic> json) =
      _$FakultasModelImpl.fromJson;

  @override
  @JsonKey(name: 'fakultas_id')
  int get fakultasId;
  @override
  @JsonKey(name: 'kode_fakultas')
  String get kodeFakultas;
  @override
  @JsonKey(name: 'nama_fakultas')
  String get namaFakultas;
  @override
  @JsonKey(ignore: true)
  _$$FakultasModelImplCopyWith<_$FakultasModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
