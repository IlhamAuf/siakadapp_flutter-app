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
  int? get prodiId => throw _privateConstructorUsedError;
  String get nidn => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_dosen')
  String get namaDosen => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_telp')
  String? get noTelp => throw _privateConstructorUsedError;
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
      @JsonKey(name: 'prodi_id') int? prodiId,
      String nidn,
      @JsonKey(name: 'nama_dosen') String namaDosen,
      String? email,
      @JsonKey(name: 'no_telp') String? noTelp,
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
    Object? prodiId = freezed,
    Object? nidn = null,
    Object? namaDosen = null,
    Object? email = freezed,
    Object? noTelp = freezed,
    Object? namaProdi = freezed,
  }) {
    return _then(_value.copyWith(
      dosenId: null == dosenId
          ? _value.dosenId
          : dosenId // ignore: cast_nullable_to_non_nullable
              as int,
      prodiId: freezed == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int?,
      nidn: null == nidn
          ? _value.nidn
          : nidn // ignore: cast_nullable_to_non_nullable
              as String,
      namaDosen: null == namaDosen
          ? _value.namaDosen
          : namaDosen // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      noTelp: freezed == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String?,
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
      @JsonKey(name: 'prodi_id') int? prodiId,
      String nidn,
      @JsonKey(name: 'nama_dosen') String namaDosen,
      String? email,
      @JsonKey(name: 'no_telp') String? noTelp,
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
    Object? prodiId = freezed,
    Object? nidn = null,
    Object? namaDosen = null,
    Object? email = freezed,
    Object? noTelp = freezed,
    Object? namaProdi = freezed,
  }) {
    return _then(_$DosenModelImpl(
      dosenId: null == dosenId
          ? _value.dosenId
          : dosenId // ignore: cast_nullable_to_non_nullable
              as int,
      prodiId: freezed == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int?,
      nidn: null == nidn
          ? _value.nidn
          : nidn // ignore: cast_nullable_to_non_nullable
              as String,
      namaDosen: null == namaDosen
          ? _value.namaDosen
          : namaDosen // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      noTelp: freezed == noTelp
          ? _value.noTelp
          : noTelp // ignore: cast_nullable_to_non_nullable
              as String?,
      namaProdi: freezed == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DosenModelImpl extends _DosenModel {
  const _$DosenModelImpl(
      {@JsonKey(name: 'dosen_id') required this.dosenId,
      @JsonKey(name: 'prodi_id') this.prodiId,
      required this.nidn,
      @JsonKey(name: 'nama_dosen') required this.namaDosen,
      this.email,
      @JsonKey(name: 'no_telp') this.noTelp,
      @JsonKey(name: 'nama_prodi') this.namaProdi})
      : super._();

  factory _$DosenModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosenModelImplFromJson(json);

  @override
  @JsonKey(name: 'dosen_id')
  final int dosenId;
  @override
  @JsonKey(name: 'prodi_id')
  final int? prodiId;
  @override
  final String nidn;
  @override
  @JsonKey(name: 'nama_dosen')
  final String namaDosen;
  @override
  final String? email;
  @override
  @JsonKey(name: 'no_telp')
  final String? noTelp;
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

abstract class _DosenModel extends DosenModel {
  const factory _DosenModel(
      {@JsonKey(name: 'dosen_id') required final int dosenId,
      @JsonKey(name: 'prodi_id') final int? prodiId,
      required final String nidn,
      @JsonKey(name: 'nama_dosen') required final String namaDosen,
      final String? email,
      @JsonKey(name: 'no_telp') final String? noTelp,
      @JsonKey(name: 'nama_prodi') final String? namaProdi}) = _$DosenModelImpl;
  const _DosenModel._() : super._();

  factory _DosenModel.fromJson(Map<String, dynamic> json) =
      _$DosenModelImpl.fromJson;

  @override
  @JsonKey(name: 'dosen_id')
  int get dosenId;
  @override
  @JsonKey(name: 'prodi_id')
  int? get prodiId;
  @override
  String get nidn;
  @override
  @JsonKey(name: 'nama_dosen')
  String get namaDosen;
  @override
  String? get email;
  @override
  @JsonKey(name: 'no_telp')
  String? get noTelp;
  @override
  @JsonKey(name: 'nama_prodi')
  String? get namaProdi;
  @override
  @JsonKey(ignore: true)
  _$$DosenModelImplCopyWith<_$DosenModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DosenResponse _$DosenResponseFromJson(Map<String, dynamic> json) {
  return _DosenResponse.fromJson(json);
}

/// @nodoc
mixin _$DosenResponse {
  List<DosenModel> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DosenResponseCopyWith<DosenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DosenResponseCopyWith<$Res> {
  factory $DosenResponseCopyWith(
          DosenResponse value, $Res Function(DosenResponse) then) =
      _$DosenResponseCopyWithImpl<$Res, DosenResponse>;
  @useResult
  $Res call({List<DosenModel> data, String message});
}

/// @nodoc
class _$DosenResponseCopyWithImpl<$Res, $Val extends DosenResponse>
    implements $DosenResponseCopyWith<$Res> {
  _$DosenResponseCopyWithImpl(this._value, this._then);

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
              as List<DosenModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DosenResponseImplCopyWith<$Res>
    implements $DosenResponseCopyWith<$Res> {
  factory _$$DosenResponseImplCopyWith(
          _$DosenResponseImpl value, $Res Function(_$DosenResponseImpl) then) =
      __$$DosenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DosenModel> data, String message});
}

/// @nodoc
class __$$DosenResponseImplCopyWithImpl<$Res>
    extends _$DosenResponseCopyWithImpl<$Res, _$DosenResponseImpl>
    implements _$$DosenResponseImplCopyWith<$Res> {
  __$$DosenResponseImplCopyWithImpl(
      _$DosenResponseImpl _value, $Res Function(_$DosenResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$DosenResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<DosenModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DosenResponseImpl implements _DosenResponse {
  const _$DosenResponseImpl(
      {required final List<DosenModel> data, required this.message})
      : _data = data;

  factory _$DosenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosenResponseImplFromJson(json);

  final List<DosenModel> _data;
  @override
  List<DosenModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final String message;

  @override
  String toString() {
    return 'DosenResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DosenResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DosenResponseImplCopyWith<_$DosenResponseImpl> get copyWith =>
      __$$DosenResponseImplCopyWithImpl<_$DosenResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DosenResponseImplToJson(
      this,
    );
  }
}

abstract class _DosenResponse implements DosenResponse {
  const factory _DosenResponse(
      {required final List<DosenModel> data,
      required final String message}) = _$DosenResponseImpl;

  factory _DosenResponse.fromJson(Map<String, dynamic> json) =
      _$DosenResponseImpl.fromJson;

  @override
  List<DosenModel> get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$DosenResponseImplCopyWith<_$DosenResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SingleDosenResponse _$SingleDosenResponseFromJson(Map<String, dynamic> json) {
  return _SingleDosenResponse.fromJson(json);
}

/// @nodoc
mixin _$SingleDosenResponse {
  DosenModel get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SingleDosenResponseCopyWith<SingleDosenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SingleDosenResponseCopyWith<$Res> {
  factory $SingleDosenResponseCopyWith(
          SingleDosenResponse value, $Res Function(SingleDosenResponse) then) =
      _$SingleDosenResponseCopyWithImpl<$Res, SingleDosenResponse>;
  @useResult
  $Res call({DosenModel data, String message});

  $DosenModelCopyWith<$Res> get data;
}

/// @nodoc
class _$SingleDosenResponseCopyWithImpl<$Res, $Val extends SingleDosenResponse>
    implements $SingleDosenResponseCopyWith<$Res> {
  _$SingleDosenResponseCopyWithImpl(this._value, this._then);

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
              as DosenModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DosenModelCopyWith<$Res> get data {
    return $DosenModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SingleDosenResponseImplCopyWith<$Res>
    implements $SingleDosenResponseCopyWith<$Res> {
  factory _$$SingleDosenResponseImplCopyWith(_$SingleDosenResponseImpl value,
          $Res Function(_$SingleDosenResponseImpl) then) =
      __$$SingleDosenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DosenModel data, String message});

  @override
  $DosenModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$SingleDosenResponseImplCopyWithImpl<$Res>
    extends _$SingleDosenResponseCopyWithImpl<$Res, _$SingleDosenResponseImpl>
    implements _$$SingleDosenResponseImplCopyWith<$Res> {
  __$$SingleDosenResponseImplCopyWithImpl(_$SingleDosenResponseImpl _value,
      $Res Function(_$SingleDosenResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$SingleDosenResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as DosenModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SingleDosenResponseImpl implements _SingleDosenResponse {
  const _$SingleDosenResponseImpl({required this.data, required this.message});

  factory _$SingleDosenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SingleDosenResponseImplFromJson(json);

  @override
  final DosenModel data;
  @override
  final String message;

  @override
  String toString() {
    return 'SingleDosenResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SingleDosenResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SingleDosenResponseImplCopyWith<_$SingleDosenResponseImpl> get copyWith =>
      __$$SingleDosenResponseImplCopyWithImpl<_$SingleDosenResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SingleDosenResponseImplToJson(
      this,
    );
  }
}

abstract class _SingleDosenResponse implements SingleDosenResponse {
  const factory _SingleDosenResponse(
      {required final DosenModel data,
      required final String message}) = _$SingleDosenResponseImpl;

  factory _SingleDosenResponse.fromJson(Map<String, dynamic> json) =
      _$SingleDosenResponseImpl.fromJson;

  @override
  DosenModel get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$SingleDosenResponseImplCopyWith<_$SingleDosenResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
