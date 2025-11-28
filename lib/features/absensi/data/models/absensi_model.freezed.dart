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
  @JsonKey(name: 'krs_id')
  int get krsId => throw _privateConstructorUsedError;
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'foto_url')
  String get fotoUrl => throw _privateConstructorUsedError;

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
      {@JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      double latitude,
      double longitude,
      @JsonKey(name: 'foto_url') String fotoUrl});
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
    Object? krsId = null,
    Object? pertemuanKe = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? fotoUrl = null,
  }) {
    return _then(_value.copyWith(
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int,
      pertemuanKe: null == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      fotoUrl: null == fotoUrl
          ? _value.fotoUrl
          : fotoUrl // ignore: cast_nullable_to_non_nullable
              as String,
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
      {@JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      double latitude,
      double longitude,
      @JsonKey(name: 'foto_url') String fotoUrl});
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
    Object? krsId = null,
    Object? pertemuanKe = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? fotoUrl = null,
  }) {
    return _then(_$AbsensiModelImpl(
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int,
      pertemuanKe: null == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      fotoUrl: null == fotoUrl
          ? _value.fotoUrl
          : fotoUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AbsensiModelImpl implements _AbsensiModel {
  const _$AbsensiModelImpl(
      {@JsonKey(name: 'krs_id') required this.krsId,
      @JsonKey(name: 'pertemuan_ke') required this.pertemuanKe,
      required this.latitude,
      required this.longitude,
      @JsonKey(name: 'foto_url') required this.fotoUrl});

  factory _$AbsensiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbsensiModelImplFromJson(json);

  @override
  @JsonKey(name: 'krs_id')
  final int krsId;
  @override
  @JsonKey(name: 'pertemuan_ke')
  final int pertemuanKe;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey(name: 'foto_url')
  final String fotoUrl;

  @override
  String toString() {
    return 'AbsensiModel(krsId: $krsId, pertemuanKe: $pertemuanKe, latitude: $latitude, longitude: $longitude, fotoUrl: $fotoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbsensiModelImpl &&
            (identical(other.krsId, krsId) || other.krsId == krsId) &&
            (identical(other.pertemuanKe, pertemuanKe) ||
                other.pertemuanKe == pertemuanKe) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.fotoUrl, fotoUrl) || other.fotoUrl == fotoUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, krsId, pertemuanKe, latitude, longitude, fotoUrl);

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
          {@JsonKey(name: 'krs_id') required final int krsId,
          @JsonKey(name: 'pertemuan_ke') required final int pertemuanKe,
          required final double latitude,
          required final double longitude,
          @JsonKey(name: 'foto_url') required final String fotoUrl}) =
      _$AbsensiModelImpl;

  factory _AbsensiModel.fromJson(Map<String, dynamic> json) =
      _$AbsensiModelImpl.fromJson;

  @override
  @JsonKey(name: 'krs_id')
  int get krsId;
  @override
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  @JsonKey(name: 'foto_url')
  String get fotoUrl;
  @override
  @JsonKey(ignore: true)
  _$$AbsensiModelImplCopyWith<_$AbsensiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
