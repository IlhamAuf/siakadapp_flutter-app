// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kurikulum_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

KurikulumModel _$KurikulumModelFromJson(Map<String, dynamic> json) {
  return _KurikulumModel.fromJson(json);
}

/// @nodoc
mixin _$KurikulumModel {
  @JsonKey(name: 'kurikulum_id')
  int get kurikulumId => throw _privateConstructorUsedError;
  @JsonKey(name: 'prodi_id')
  int get prodiId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_kurikulum')
  String get kodeKurikulum => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_kurikulum')
  String get namaKurikulum => throw _privateConstructorUsedError;
  @JsonKey(name: 'tahun_mulai')
  int get tahunMulai => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_kurikulum')
  bool get statusKurikulum => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_prodi')
  String? get namaProdi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KurikulumModelCopyWith<KurikulumModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KurikulumModelCopyWith<$Res> {
  factory $KurikulumModelCopyWith(
          KurikulumModel value, $Res Function(KurikulumModel) then) =
      _$KurikulumModelCopyWithImpl<$Res, KurikulumModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'kurikulum_id') int kurikulumId,
      @JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'kode_kurikulum') String kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') String namaKurikulum,
      @JsonKey(name: 'tahun_mulai') int tahunMulai,
      @JsonKey(name: 'status_kurikulum') bool statusKurikulum,
      @JsonKey(name: 'nama_prodi') String? namaProdi});
}

/// @nodoc
class _$KurikulumModelCopyWithImpl<$Res, $Val extends KurikulumModel>
    implements $KurikulumModelCopyWith<$Res> {
  _$KurikulumModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kurikulumId = null,
    Object? prodiId = null,
    Object? kodeKurikulum = null,
    Object? namaKurikulum = null,
    Object? tahunMulai = null,
    Object? statusKurikulum = null,
    Object? namaProdi = freezed,
  }) {
    return _then(_value.copyWith(
      kurikulumId: null == kurikulumId
          ? _value.kurikulumId
          : kurikulumId // ignore: cast_nullable_to_non_nullable
              as int,
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
      kodeKurikulum: null == kodeKurikulum
          ? _value.kodeKurikulum
          : kodeKurikulum // ignore: cast_nullable_to_non_nullable
              as String,
      namaKurikulum: null == namaKurikulum
          ? _value.namaKurikulum
          : namaKurikulum // ignore: cast_nullable_to_non_nullable
              as String,
      tahunMulai: null == tahunMulai
          ? _value.tahunMulai
          : tahunMulai // ignore: cast_nullable_to_non_nullable
              as int,
      statusKurikulum: null == statusKurikulum
          ? _value.statusKurikulum
          : statusKurikulum // ignore: cast_nullable_to_non_nullable
              as bool,
      namaProdi: freezed == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KurikulumModelImplCopyWith<$Res>
    implements $KurikulumModelCopyWith<$Res> {
  factory _$$KurikulumModelImplCopyWith(_$KurikulumModelImpl value,
          $Res Function(_$KurikulumModelImpl) then) =
      __$$KurikulumModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'kurikulum_id') int kurikulumId,
      @JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'kode_kurikulum') String kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') String namaKurikulum,
      @JsonKey(name: 'tahun_mulai') int tahunMulai,
      @JsonKey(name: 'status_kurikulum') bool statusKurikulum,
      @JsonKey(name: 'nama_prodi') String? namaProdi});
}

/// @nodoc
class __$$KurikulumModelImplCopyWithImpl<$Res>
    extends _$KurikulumModelCopyWithImpl<$Res, _$KurikulumModelImpl>
    implements _$$KurikulumModelImplCopyWith<$Res> {
  __$$KurikulumModelImplCopyWithImpl(
      _$KurikulumModelImpl _value, $Res Function(_$KurikulumModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kurikulumId = null,
    Object? prodiId = null,
    Object? kodeKurikulum = null,
    Object? namaKurikulum = null,
    Object? tahunMulai = null,
    Object? statusKurikulum = null,
    Object? namaProdi = freezed,
  }) {
    return _then(_$KurikulumModelImpl(
      kurikulumId: null == kurikulumId
          ? _value.kurikulumId
          : kurikulumId // ignore: cast_nullable_to_non_nullable
              as int,
      prodiId: null == prodiId
          ? _value.prodiId
          : prodiId // ignore: cast_nullable_to_non_nullable
              as int,
      kodeKurikulum: null == kodeKurikulum
          ? _value.kodeKurikulum
          : kodeKurikulum // ignore: cast_nullable_to_non_nullable
              as String,
      namaKurikulum: null == namaKurikulum
          ? _value.namaKurikulum
          : namaKurikulum // ignore: cast_nullable_to_non_nullable
              as String,
      tahunMulai: null == tahunMulai
          ? _value.tahunMulai
          : tahunMulai // ignore: cast_nullable_to_non_nullable
              as int,
      statusKurikulum: null == statusKurikulum
          ? _value.statusKurikulum
          : statusKurikulum // ignore: cast_nullable_to_non_nullable
              as bool,
      namaProdi: freezed == namaProdi
          ? _value.namaProdi
          : namaProdi // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KurikulumModelImpl implements _KurikulumModel {
  const _$KurikulumModelImpl(
      {@JsonKey(name: 'kurikulum_id') required this.kurikulumId,
      @JsonKey(name: 'prodi_id') required this.prodiId,
      @JsonKey(name: 'kode_kurikulum') required this.kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') required this.namaKurikulum,
      @JsonKey(name: 'tahun_mulai') required this.tahunMulai,
      @JsonKey(name: 'status_kurikulum') required this.statusKurikulum,
      @JsonKey(name: 'nama_prodi') this.namaProdi});

  factory _$KurikulumModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$KurikulumModelImplFromJson(json);

  @override
  @JsonKey(name: 'kurikulum_id')
  final int kurikulumId;
  @override
  @JsonKey(name: 'prodi_id')
  final int prodiId;
  @override
  @JsonKey(name: 'kode_kurikulum')
  final String kodeKurikulum;
  @override
  @JsonKey(name: 'nama_kurikulum')
  final String namaKurikulum;
  @override
  @JsonKey(name: 'tahun_mulai')
  final int tahunMulai;
  @override
  @JsonKey(name: 'status_kurikulum')
  final bool statusKurikulum;
  @override
  @JsonKey(name: 'nama_prodi')
  final String? namaProdi;

  @override
  String toString() {
    return 'KurikulumModel(kurikulumId: $kurikulumId, prodiId: $prodiId, kodeKurikulum: $kodeKurikulum, namaKurikulum: $namaKurikulum, tahunMulai: $tahunMulai, statusKurikulum: $statusKurikulum, namaProdi: $namaProdi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KurikulumModelImpl &&
            (identical(other.kurikulumId, kurikulumId) ||
                other.kurikulumId == kurikulumId) &&
            (identical(other.prodiId, prodiId) || other.prodiId == prodiId) &&
            (identical(other.kodeKurikulum, kodeKurikulum) ||
                other.kodeKurikulum == kodeKurikulum) &&
            (identical(other.namaKurikulum, namaKurikulum) ||
                other.namaKurikulum == namaKurikulum) &&
            (identical(other.tahunMulai, tahunMulai) ||
                other.tahunMulai == tahunMulai) &&
            (identical(other.statusKurikulum, statusKurikulum) ||
                other.statusKurikulum == statusKurikulum) &&
            (identical(other.namaProdi, namaProdi) ||
                other.namaProdi == namaProdi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, kurikulumId, prodiId,
      kodeKurikulum, namaKurikulum, tahunMulai, statusKurikulum, namaProdi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KurikulumModelImplCopyWith<_$KurikulumModelImpl> get copyWith =>
      __$$KurikulumModelImplCopyWithImpl<_$KurikulumModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KurikulumModelImplToJson(
      this,
    );
  }
}

abstract class _KurikulumModel implements KurikulumModel {
  const factory _KurikulumModel(
      {@JsonKey(name: 'kurikulum_id') required final int kurikulumId,
      @JsonKey(name: 'prodi_id') required final int prodiId,
      @JsonKey(name: 'kode_kurikulum') required final String kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') required final String namaKurikulum,
      @JsonKey(name: 'tahun_mulai') required final int tahunMulai,
      @JsonKey(name: 'status_kurikulum') required final bool statusKurikulum,
      @JsonKey(name: 'nama_prodi')
      final String? namaProdi}) = _$KurikulumModelImpl;

  factory _KurikulumModel.fromJson(Map<String, dynamic> json) =
      _$KurikulumModelImpl.fromJson;

  @override
  @JsonKey(name: 'kurikulum_id')
  int get kurikulumId;
  @override
  @JsonKey(name: 'prodi_id')
  int get prodiId;
  @override
  @JsonKey(name: 'kode_kurikulum')
  String get kodeKurikulum;
  @override
  @JsonKey(name: 'nama_kurikulum')
  String get namaKurikulum;
  @override
  @JsonKey(name: 'tahun_mulai')
  int get tahunMulai;
  @override
  @JsonKey(name: 'status_kurikulum')
  bool get statusKurikulum;
  @override
  @JsonKey(name: 'nama_prodi')
  String? get namaProdi;
  @override
  @JsonKey(ignore: true)
  _$$KurikulumModelImplCopyWith<_$KurikulumModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

KurikulumResponse _$KurikulumResponseFromJson(Map<String, dynamic> json) {
  return _KurikulumResponse.fromJson(json);
}

/// @nodoc
mixin _$KurikulumResponse {
  List<KurikulumModel> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KurikulumResponseCopyWith<KurikulumResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KurikulumResponseCopyWith<$Res> {
  factory $KurikulumResponseCopyWith(
          KurikulumResponse value, $Res Function(KurikulumResponse) then) =
      _$KurikulumResponseCopyWithImpl<$Res, KurikulumResponse>;
  @useResult
  $Res call({List<KurikulumModel> data, String message});
}

/// @nodoc
class _$KurikulumResponseCopyWithImpl<$Res, $Val extends KurikulumResponse>
    implements $KurikulumResponseCopyWith<$Res> {
  _$KurikulumResponseCopyWithImpl(this._value, this._then);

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
              as List<KurikulumModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KurikulumResponseImplCopyWith<$Res>
    implements $KurikulumResponseCopyWith<$Res> {
  factory _$$KurikulumResponseImplCopyWith(_$KurikulumResponseImpl value,
          $Res Function(_$KurikulumResponseImpl) then) =
      __$$KurikulumResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<KurikulumModel> data, String message});
}

/// @nodoc
class __$$KurikulumResponseImplCopyWithImpl<$Res>
    extends _$KurikulumResponseCopyWithImpl<$Res, _$KurikulumResponseImpl>
    implements _$$KurikulumResponseImplCopyWith<$Res> {
  __$$KurikulumResponseImplCopyWithImpl(_$KurikulumResponseImpl _value,
      $Res Function(_$KurikulumResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$KurikulumResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<KurikulumModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KurikulumResponseImpl implements _KurikulumResponse {
  const _$KurikulumResponseImpl(
      {required final List<KurikulumModel> data, required this.message})
      : _data = data;

  factory _$KurikulumResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$KurikulumResponseImplFromJson(json);

  final List<KurikulumModel> _data;
  @override
  List<KurikulumModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final String message;

  @override
  String toString() {
    return 'KurikulumResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KurikulumResponseImpl &&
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
  _$$KurikulumResponseImplCopyWith<_$KurikulumResponseImpl> get copyWith =>
      __$$KurikulumResponseImplCopyWithImpl<_$KurikulumResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KurikulumResponseImplToJson(
      this,
    );
  }
}

abstract class _KurikulumResponse implements KurikulumResponse {
  const factory _KurikulumResponse(
      {required final List<KurikulumModel> data,
      required final String message}) = _$KurikulumResponseImpl;

  factory _KurikulumResponse.fromJson(Map<String, dynamic> json) =
      _$KurikulumResponseImpl.fromJson;

  @override
  List<KurikulumModel> get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$KurikulumResponseImplCopyWith<_$KurikulumResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SingleKurikulumResponse _$SingleKurikulumResponseFromJson(
    Map<String, dynamic> json) {
  return _SingleKurikulumResponse.fromJson(json);
}

/// @nodoc
mixin _$SingleKurikulumResponse {
  KurikulumModel get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SingleKurikulumResponseCopyWith<SingleKurikulumResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SingleKurikulumResponseCopyWith<$Res> {
  factory $SingleKurikulumResponseCopyWith(SingleKurikulumResponse value,
          $Res Function(SingleKurikulumResponse) then) =
      _$SingleKurikulumResponseCopyWithImpl<$Res, SingleKurikulumResponse>;
  @useResult
  $Res call({KurikulumModel data, String message});

  $KurikulumModelCopyWith<$Res> get data;
}

/// @nodoc
class _$SingleKurikulumResponseCopyWithImpl<$Res,
        $Val extends SingleKurikulumResponse>
    implements $SingleKurikulumResponseCopyWith<$Res> {
  _$SingleKurikulumResponseCopyWithImpl(this._value, this._then);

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
              as KurikulumModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $KurikulumModelCopyWith<$Res> get data {
    return $KurikulumModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SingleKurikulumResponseImplCopyWith<$Res>
    implements $SingleKurikulumResponseCopyWith<$Res> {
  factory _$$SingleKurikulumResponseImplCopyWith(
          _$SingleKurikulumResponseImpl value,
          $Res Function(_$SingleKurikulumResponseImpl) then) =
      __$$SingleKurikulumResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({KurikulumModel data, String message});

  @override
  $KurikulumModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$SingleKurikulumResponseImplCopyWithImpl<$Res>
    extends _$SingleKurikulumResponseCopyWithImpl<$Res,
        _$SingleKurikulumResponseImpl>
    implements _$$SingleKurikulumResponseImplCopyWith<$Res> {
  __$$SingleKurikulumResponseImplCopyWithImpl(
      _$SingleKurikulumResponseImpl _value,
      $Res Function(_$SingleKurikulumResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$SingleKurikulumResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as KurikulumModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SingleKurikulumResponseImpl implements _SingleKurikulumResponse {
  const _$SingleKurikulumResponseImpl(
      {required this.data, required this.message});

  factory _$SingleKurikulumResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SingleKurikulumResponseImplFromJson(json);

  @override
  final KurikulumModel data;
  @override
  final String message;

  @override
  String toString() {
    return 'SingleKurikulumResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SingleKurikulumResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SingleKurikulumResponseImplCopyWith<_$SingleKurikulumResponseImpl>
      get copyWith => __$$SingleKurikulumResponseImplCopyWithImpl<
          _$SingleKurikulumResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SingleKurikulumResponseImplToJson(
      this,
    );
  }
}

abstract class _SingleKurikulumResponse implements SingleKurikulumResponse {
  const factory _SingleKurikulumResponse(
      {required final KurikulumModel data,
      required final String message}) = _$SingleKurikulumResponseImpl;

  factory _SingleKurikulumResponse.fromJson(Map<String, dynamic> json) =
      _$SingleKurikulumResponseImpl.fromJson;

  @override
  KurikulumModel get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$SingleKurikulumResponseImplCopyWith<_$SingleKurikulumResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
