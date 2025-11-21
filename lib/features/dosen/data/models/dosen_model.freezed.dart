// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dosen_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DosenModel _$DosenModelFromJson(Map<String, dynamic> json) {
  return _DosenModel.fromJson(json);
}

/// @nodoc
mixin _$DosenModel {
  @JsonKey(name: 'dosen_id')
  int get dosenId => throw _privateConstructorUsedError;
  @JsonKey(name: 'prodi_id')
  int get prodiId => throw _privateConstructorUsedError;
  String get nidn => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_dosen')
  String get namaDosen => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_telp')
  String get noTelp => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_prodi')
  String? get namaProdi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DosenModelCopyWith<DosenModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DosenModelCopyWith<$Res> {
  factory $DosenModelCopyWith(
          DosenModel value, $Res Function(DosenModel) then) =
      _$DosenModelCopyWithImpl<$Res, DosenModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'dosen_id') int dosenId,
      @JsonKey(name: 'prodi_id') int prodiId,
      String nidn,
      @JsonKey(name: 'nama_dosen') String namaDosen,
      String email,
      @JsonKey(name: 'no_telp') String noTelp,
      @JsonKey(name: 'nama_prodi') String? namaProdi});
}

/// @nodoc
class _$DosenModelCopyWithImpl<$Res, $Val extends DosenModel>
    implements $DosenModelCopyWith<$Res> {
  _$DosenModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dosenId = null,
    Object? prodiId = null,
    Object? nidn = null,
    Object? namaDosen = null,
    Object? email = null,
    Object? noTelp = null,
    Object? namaProdi = freezed,
  }) {
    return _then(_value.copyWith(
      dosenId: null == dosenId
          ? _value.dosenId
          : dosenId // ignore: cast_nullable_to_non_nullable
              as int,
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
      namaProdi: freezed == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DosenModelImplCopyWith<$Res>
    implements $DosenModelCopyWith<$Res> {
  factory _$$DosenModelImplCopyWith(
          _$DosenModelImpl value, $Res Function(_$DosenModelImpl) then) =
      __$$DosenModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'dosen_id') int dosenId,
      @JsonKey(name: 'prodi_id') int prodiId,
      String nidn,
      @JsonKey(name: 'nama_dosen') String namaDosen,
      String email,
      @JsonKey(name: 'no_telp') String noTelp,
      @JsonKey(name: 'nama_prodi') String? namaProdi});
}

/// @nodoc
class __$$DosenModelImplCopyWithImpl<$Res>
    extends _$DosenModelCopyWithImpl<$Res, _$DosenModelImpl>
    implements _$$DosenModelImplCopyWith<$Res> {
  __$$DosenModelImplCopyWithImpl(
      _$DosenModelImpl _value, $Res Function(_$DosenModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dosenId = null,
    Object? prodiId = null,
    Object? nidn = null,
    Object? namaDosen = null,
    Object? email = null,
    Object? noTelp = null,
    Object? namaProdi = freezed,
  }) {
    return _then(_$DosenModelImpl(
      dosenId: null == dosenId
          ? _value.dosenId
          : dosenId // ignore: cast_nullable_to_non_nullable
              as int,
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
      namaProdi: freezed == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DosenModelImpl implements _DosenModel {
  const _$DosenModelImpl(
      {@JsonKey(name: 'dosen_id') required this.dosenId,
      @JsonKey(name: 'prodi_id') required this.prodiId,
      required this.nidn,
      @JsonKey(name: 'nama_dosen') required this.namaDosen,
      required this.email,
      @JsonKey(name: 'no_telp') required this.noTelp,
      @JsonKey(name: 'nama_prodi') this.namaProdi});

  factory _$DosenModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosenModelImplFromJson(json);

  @override
  @JsonKey(name: 'dosen_id')
  final int dosenId;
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
  @JsonKey(name: 'nama_prodi')
  final String? namaProdi;

  @override
  String toString() {
    return 'DosenModel(dosenId: $dosenId, prodiId: $prodiId, nidn: $nidn, namaDosen: $namaDosen, email: $email, noTelp: $noTelp, namaProdi: $namaProdi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DosenModelImpl &&
            (identical(other.dosenId, dosenId) || other.dosenId == dosenId) &&
            (identical(other.prodiId, prodiId) || other.prodiId == prodiId) &&
            (identical(other.nidn, nidn) || other.nidn == nidn) &&
            (identical(other.namaDosen, namaDosen) ||
                other.namaDosen == namaDosen) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.noTelp, noTelp) || other.noTelp == noTelp) &&
            (identical(other.namaProdi, namaProdi) ||
                other.namaProdi == namaProdi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, dosenId, prodiId, nidn, namaDosen, email, noTelp, namaProdi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DosenModelImplCopyWith<_$DosenModelImpl> get copyWith =>
      __$$DosenModelImplCopyWithImpl<_$DosenModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DosenModelImplToJson(
      this,
    );
  }
}

abstract class _DosenModel implements DosenModel {
  const factory _DosenModel(
      {@JsonKey(name: 'dosen_id') required final int dosenId,
      @JsonKey(name: 'prodi_id') required final int prodiId,
      required final String nidn,
      @JsonKey(name: 'nama_dosen') required final String namaDosen,
      required final String email,
      @JsonKey(name: 'no_telp') required final String noTelp,
      @JsonKey(name: 'nama_prodi') final String? namaProdi}) = _$DosenModelImpl;

  factory _DosenModel.fromJson(Map<String, dynamic> json) =
      _$DosenModelImpl.fromJson;

  @override
  @JsonKey(name: 'dosen_id')
  int get dosenId;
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
  @JsonKey(name: 'nama_prodi')
  String? get namaProdi;
  @override
  @JsonKey(ignore: true)
  _$$DosenModelImplCopyWith<_$DosenModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
