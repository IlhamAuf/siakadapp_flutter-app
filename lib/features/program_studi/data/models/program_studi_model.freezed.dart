// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program_studi_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProgramStudiModel _$ProgramStudiModelFromJson(Map<String, dynamic> json) {
  return _ProgramStudiModel.fromJson(json);
}

/// @nodoc
mixin _$ProgramStudiModel {
  @JsonKey(name: 'prodi_id')
  int get prodiId => throw _privateConstructorUsedError;
  @JsonKey(name: 'fakultas_id')
  int get fakultasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_prodi')
  String get kodeProdi => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_prodi')
  String get namaProdi => throw _privateConstructorUsedError;
  String get jenjang => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_fakultas')
  String? get namaFakultas => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProgramStudiModelCopyWith<ProgramStudiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgramStudiModelCopyWith<$Res> {
  factory $ProgramStudiModelCopyWith(
          ProgramStudiModel value, $Res Function(ProgramStudiModel) then) =
      _$ProgramStudiModelCopyWithImpl<$Res, ProgramStudiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'fakultas_id') int fakultasId,
      @JsonKey(name: 'kode_prodi') String kodeProdi,
      @JsonKey(name: 'nama_prodi') String namaProdi,
      String jenjang,
      @JsonKey(name: 'nama_fakultas') String? namaFakultas});
}

/// @nodoc
class _$ProgramStudiModelCopyWithImpl<$Res, $Val extends ProgramStudiModel>
    implements $ProgramStudiModelCopyWith<$Res> {
  _$ProgramStudiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? fakultasId = null,
    Object? kodeProdi = null,
    Object? namaProdi = null,
    Object? jenjang = null,
    Object? namaFakultas = freezed,
  }) {
    return _then(_value.copyWith(
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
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
      namaFakultas: freezed == namaFakultas
          ? _value.namaFakultas
          : namaFakultas // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProgramStudiModelImplCopyWith<$Res>
    implements $ProgramStudiModelCopyWith<$Res> {
  factory _$$ProgramStudiModelImplCopyWith(_$ProgramStudiModelImpl value,
          $Res Function(_$ProgramStudiModelImpl) then) =
      __$$ProgramStudiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'fakultas_id') int fakultasId,
      @JsonKey(name: 'kode_prodi') String kodeProdi,
      @JsonKey(name: 'nama_prodi') String namaProdi,
      String jenjang,
      @JsonKey(name: 'nama_fakultas') String? namaFakultas});
}

/// @nodoc
class __$$ProgramStudiModelImplCopyWithImpl<$Res>
    extends _$ProgramStudiModelCopyWithImpl<$Res, _$ProgramStudiModelImpl>
    implements _$$ProgramStudiModelImplCopyWith<$Res> {
  __$$ProgramStudiModelImplCopyWithImpl(_$ProgramStudiModelImpl _value,
      $Res Function(_$ProgramStudiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? fakultasId = null,
    Object? kodeProdi = null,
    Object? namaProdi = null,
    Object? jenjang = null,
    Object? namaFakultas = freezed,
  }) {
    return _then(_$ProgramStudiModelImpl(
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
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
      namaFakultas: freezed == namaFakultas
          ? _value.namaFakultas
          : namaFakultas // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgramStudiModelImpl implements _ProgramStudiModel {
  const _$ProgramStudiModelImpl(
      {@JsonKey(name: 'prodi_id') required this.prodiId,
      @JsonKey(name: 'fakultas_id') required this.fakultasId,
      @JsonKey(name: 'kode_prodi') required this.kodeProdi,
      @JsonKey(name: 'nama_prodi') required this.namaProdi,
      required this.jenjang,
      @JsonKey(name: 'nama_fakultas') this.namaFakultas});

  factory _$ProgramStudiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgramStudiModelImplFromJson(json);

  @override
  @JsonKey(name: 'prodi_id')
  final int prodiId;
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
  @JsonKey(name: 'nama_fakultas')
  final String? namaFakultas;

  @override
  String toString() {
    return 'ProgramStudiModel(prodiId: $prodiId, fakultasId: $fakultasId, kodeProdi: $kodeProdi, namaProdi: $namaProdi, jenjang: $jenjang, namaFakultas: $namaFakultas)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgramStudiModelImpl &&
            (identical(other.prodiId, prodiId) || other.prodiId == prodiId) &&
            (identical(other.fakultasId, fakultasId) ||
                other.fakultasId == fakultasId) &&
            (identical(other.kodeProdi, kodeProdi) ||
                other.kodeProdi == kodeProdi) &&
            (identical(other.namaProdi, namaProdi) ||
                other.namaProdi == namaProdi) &&
            (identical(other.jenjang, jenjang) || other.jenjang == jenjang) &&
            (identical(other.namaFakultas, namaFakultas) ||
                other.namaFakultas == namaFakultas));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, prodiId, fakultasId, kodeProdi,
      namaProdi, jenjang, namaFakultas);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgramStudiModelImplCopyWith<_$ProgramStudiModelImpl> get copyWith =>
      __$$ProgramStudiModelImplCopyWithImpl<_$ProgramStudiModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgramStudiModelImplToJson(
      this,
    );
  }
}

abstract class _ProgramStudiModel implements ProgramStudiModel {
  const factory _ProgramStudiModel(
          {@JsonKey(name: 'prodi_id') required final int prodiId,
          @JsonKey(name: 'fakultas_id') required final int fakultasId,
          @JsonKey(name: 'kode_prodi') required final String kodeProdi,
          @JsonKey(name: 'nama_prodi') required final String namaProdi,
          required final String jenjang,
          @JsonKey(name: 'nama_fakultas') final String? namaFakultas}) =
      _$ProgramStudiModelImpl;

  factory _ProgramStudiModel.fromJson(Map<String, dynamic> json) =
      _$ProgramStudiModelImpl.fromJson;

  @override
  @JsonKey(name: 'prodi_id')
  int get prodiId;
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
  @JsonKey(name: 'nama_fakultas')
  String? get namaFakultas;
  @override
  @JsonKey(ignore: true)
  _$$ProgramStudiModelImplCopyWith<_$ProgramStudiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProgramStudiResponse _$ProgramStudiResponseFromJson(Map<String, dynamic> json) {
  return _ProgramStudiResponse.fromJson(json);
}

/// @nodoc
mixin _$ProgramStudiResponse {
  List<ProgramStudiModel> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProgramStudiResponseCopyWith<ProgramStudiResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgramStudiResponseCopyWith<$Res> {
  factory $ProgramStudiResponseCopyWith(ProgramStudiResponse value,
          $Res Function(ProgramStudiResponse) then) =
      _$ProgramStudiResponseCopyWithImpl<$Res, ProgramStudiResponse>;
  @useResult
  $Res call({List<ProgramStudiModel> data, String message});
}

/// @nodoc
class _$ProgramStudiResponseCopyWithImpl<$Res,
        $Val extends ProgramStudiResponse>
    implements $ProgramStudiResponseCopyWith<$Res> {
  _$ProgramStudiResponseCopyWithImpl(this._value, this._then);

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
              as List<ProgramStudiModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProgramStudiResponseImplCopyWith<$Res>
    implements $ProgramStudiResponseCopyWith<$Res> {
  factory _$$ProgramStudiResponseImplCopyWith(_$ProgramStudiResponseImpl value,
          $Res Function(_$ProgramStudiResponseImpl) then) =
      __$$ProgramStudiResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ProgramStudiModel> data, String message});
}

/// @nodoc
class __$$ProgramStudiResponseImplCopyWithImpl<$Res>
    extends _$ProgramStudiResponseCopyWithImpl<$Res, _$ProgramStudiResponseImpl>
    implements _$$ProgramStudiResponseImplCopyWith<$Res> {
  __$$ProgramStudiResponseImplCopyWithImpl(_$ProgramStudiResponseImpl _value,
      $Res Function(_$ProgramStudiResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$ProgramStudiResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ProgramStudiModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgramStudiResponseImpl implements _ProgramStudiResponse {
  const _$ProgramStudiResponseImpl(
      {required final List<ProgramStudiModel> data, required this.message})
      : _data = data;

  factory _$ProgramStudiResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgramStudiResponseImplFromJson(json);

  final List<ProgramStudiModel> _data;
  @override
  List<ProgramStudiModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final String message;

  @override
  String toString() {
    return 'ProgramStudiResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgramStudiResponseImpl &&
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
  _$$ProgramStudiResponseImplCopyWith<_$ProgramStudiResponseImpl>
      get copyWith =>
          __$$ProgramStudiResponseImplCopyWithImpl<_$ProgramStudiResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgramStudiResponseImplToJson(
      this,
    );
  }
}

abstract class _ProgramStudiResponse implements ProgramStudiResponse {
  const factory _ProgramStudiResponse(
      {required final List<ProgramStudiModel> data,
      required final String message}) = _$ProgramStudiResponseImpl;

  factory _ProgramStudiResponse.fromJson(Map<String, dynamic> json) =
      _$ProgramStudiResponseImpl.fromJson;

  @override
  List<ProgramStudiModel> get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$ProgramStudiResponseImplCopyWith<_$ProgramStudiResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SingleProgramStudiResponse _$SingleProgramStudiResponseFromJson(
    Map<String, dynamic> json) {
  return _SingleProgramStudiResponse.fromJson(json);
}

/// @nodoc
mixin _$SingleProgramStudiResponse {
  ProgramStudiModel get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SingleProgramStudiResponseCopyWith<SingleProgramStudiResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SingleProgramStudiResponseCopyWith<$Res> {
  factory $SingleProgramStudiResponseCopyWith(SingleProgramStudiResponse value,
          $Res Function(SingleProgramStudiResponse) then) =
      _$SingleProgramStudiResponseCopyWithImpl<$Res,
          SingleProgramStudiResponse>;
  @useResult
  $Res call({ProgramStudiModel data, String message});

  $ProgramStudiModelCopyWith<$Res> get data;
}

/// @nodoc
class _$SingleProgramStudiResponseCopyWithImpl<$Res,
        $Val extends SingleProgramStudiResponse>
    implements $SingleProgramStudiResponseCopyWith<$Res> {
  _$SingleProgramStudiResponseCopyWithImpl(this._value, this._then);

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
              as ProgramStudiModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProgramStudiModelCopyWith<$Res> get data {
    return $ProgramStudiModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SingleProgramStudiResponseImplCopyWith<$Res>
    implements $SingleProgramStudiResponseCopyWith<$Res> {
  factory _$$SingleProgramStudiResponseImplCopyWith(
          _$SingleProgramStudiResponseImpl value,
          $Res Function(_$SingleProgramStudiResponseImpl) then) =
      __$$SingleProgramStudiResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ProgramStudiModel data, String message});

  @override
  $ProgramStudiModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$SingleProgramStudiResponseImplCopyWithImpl<$Res>
    extends _$SingleProgramStudiResponseCopyWithImpl<$Res,
        _$SingleProgramStudiResponseImpl>
    implements _$$SingleProgramStudiResponseImplCopyWith<$Res> {
  __$$SingleProgramStudiResponseImplCopyWithImpl(
      _$SingleProgramStudiResponseImpl _value,
      $Res Function(_$SingleProgramStudiResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$SingleProgramStudiResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ProgramStudiModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SingleProgramStudiResponseImpl implements _SingleProgramStudiResponse {
  const _$SingleProgramStudiResponseImpl(
      {required this.data, required this.message});

  factory _$SingleProgramStudiResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SingleProgramStudiResponseImplFromJson(json);

  @override
  final ProgramStudiModel data;
  @override
  final String message;

  @override
  String toString() {
    return 'SingleProgramStudiResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SingleProgramStudiResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SingleProgramStudiResponseImplCopyWith<_$SingleProgramStudiResponseImpl>
      get copyWith => __$$SingleProgramStudiResponseImplCopyWithImpl<
          _$SingleProgramStudiResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SingleProgramStudiResponseImplToJson(
      this,
    );
  }
}

abstract class _SingleProgramStudiResponse
    implements SingleProgramStudiResponse {
  const factory _SingleProgramStudiResponse(
      {required final ProgramStudiModel data,
      required final String message}) = _$SingleProgramStudiResponseImpl;

  factory _SingleProgramStudiResponse.fromJson(Map<String, dynamic> json) =
      _$SingleProgramStudiResponseImpl.fromJson;

  @override
  ProgramStudiModel get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$SingleProgramStudiResponseImplCopyWith<_$SingleProgramStudiResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
