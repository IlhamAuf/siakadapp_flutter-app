// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dosen_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DosenRequest _$DosenRequestFromJson(Map<String, dynamic> json) {
  return _DosenRequest.fromJson(json);
}

/// @nodoc
mixin _$DosenRequest {
  @JsonKey(name: 'prodi_id')
  int get prodiId => throw _privateConstructorUsedError;
  String get nidn => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_dosen')
  String get namaDosen => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_telp')
  String get noTelp => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DosenRequestCopyWith<DosenRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DosenRequestCopyWith<$Res> {
  factory $DosenRequestCopyWith(
          DosenRequest value, $Res Function(DosenRequest) then) =
      _$DosenRequestCopyWithImpl<$Res, DosenRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      String nidn,
      @JsonKey(name: 'nama_dosen') String namaDosen,
      String email,
      @JsonKey(name: 'no_telp') String noTelp});
}

/// @nodoc
class _$DosenRequestCopyWithImpl<$Res, $Val extends DosenRequest>
    implements $DosenRequestCopyWith<$Res> {
  _$DosenRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? nidn = null,
    Object? namaDosen = null,
    Object? email = null,
    Object? noTelp = null,
  }) {
    return _then(_value.copyWith(
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
      nidn: null == nidn
          ? _value.nidn
          : nidn // ignore: cast_nullable_to_non_nullable
              as String,
      namaDosen: null == namaDosen
          ? _value.namaDosen
          : namaDosen // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      noTelp: null == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DosenRequestImplCopyWith<$Res>
    implements $DosenRequestCopyWith<$Res> {
  factory _$$DosenRequestImplCopyWith(
          _$DosenRequestImpl value, $Res Function(_$DosenRequestImpl) then) =
      __$$DosenRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      String nidn,
      @JsonKey(name: 'nama_dosen') String namaDosen,
      String email,
      @JsonKey(name: 'no_telp') String noTelp});
}

/// @nodoc
class __$$DosenRequestImplCopyWithImpl<$Res>
    extends _$DosenRequestCopyWithImpl<$Res, _$DosenRequestImpl>
    implements _$$DosenRequestImplCopyWith<$Res> {
  __$$DosenRequestImplCopyWithImpl(
      _$DosenRequestImpl _value, $Res Function(_$DosenRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? nidn = null,
    Object? namaDosen = null,
    Object? email = null,
    Object? noTelp = null,
  }) {
    return _then(_$DosenRequestImpl(
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
      nidn: null == nidn
          ? _value.nidn
          : nidn // ignore: cast_nullable_to_non_nullable
              as String,
      namaDosen: null == namaDosen
          ? _value.namaDosen
          : namaDosen // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      noTelp: null == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DosenRequestImpl implements _DosenRequest {
  const _$DosenRequestImpl(
      {@JsonKey(name: 'prodi_id') required this.prodiId,
      required this.nidn,
      @JsonKey(name: 'nama_dosen') required this.namaDosen,
      required this.email,
      @JsonKey(name: 'no_telp') required this.noTelp});

  factory _$DosenRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosenRequestImplFromJson(json);

  @override
  @JsonKey(name: 'prodi_id')
  final int prodiId;
  @override
  final String nidn;
  @override
  @JsonKey(name: 'nama_dosen')
  final String namaDosen;
  @override
  final String email;
  @override
  @JsonKey(name: 'no_telp')
  final String noTelp;

  @override
  String toString() {
    return 'DosenRequest(prodiId: $prodiId, nidn: $nidn, namaDosen: $namaDosen, email: $email, noTelp: $noTelp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DosenRequestImpl &&
            (identical(other.prodiId, prodiId) || other.prodiId == prodiId) &&
            (identical(other.nidn, nidn) || other.nidn == nidn) &&
            (identical(other.namaDosen, namaDosen) ||
                other.namaDosen == namaDosen) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.noTelp, noTelp) || other.noTelp == noTelp));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, prodiId, nidn, namaDosen, email, noTelp);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DosenRequestImplCopyWith<_$DosenRequestImpl> get copyWith =>
      __$$DosenRequestImplCopyWithImpl<_$DosenRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DosenRequestImplToJson(
      this,
    );
  }
}

abstract class _DosenRequest implements DosenRequest {
  const factory _DosenRequest(
          {@JsonKey(name: 'prodi_id') required final int prodiId,
          required final String nidn,
          @JsonKey(name: 'nama_dosen') required final String namaDosen,
          required final String email,
          @JsonKey(name: 'no_telp') required final String noTelp}) =
      _$DosenRequestImpl;

  factory _DosenRequest.fromJson(Map<String, dynamic> json) =
      _$DosenRequestImpl.fromJson;

  @override
  @JsonKey(name: 'prodi_id')
  int get prodiId;
  @override
  String get nidn;
  @override
  @JsonKey(name: 'nama_dosen')
  String get namaDosen;
  @override
  String get email;
  @override
  @JsonKey(name: 'no_telp')
  String get noTelp;
  @override
  @JsonKey(ignore: true)
  _$$DosenRequestImplCopyWith<_$DosenRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
