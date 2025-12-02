// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mata_kuliah_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MataKuliahModel _$MataKuliahModelFromJson(Map<String, dynamic> json) {
  return _MataKuliahModel.fromJson(json);
}

/// @nodoc
mixin _$MataKuliahModel {
  @JsonKey(name: 'matakuliah_id')
  int get matakuliahId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kurikulum_id')
  int get kurikulumId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_mk')
  String get kodeMk => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_mk')
  String get namaMk => throw _privateConstructorUsedError;
  int get sks => throw _privateConstructorUsedError;
  @JsonKey(name: 'semester_wajib')
  int get semesterWajib => throw _privateConstructorUsedError;
  @JsonKey(name: 'tipe_mk')
  String? get tipeMk => throw _privateConstructorUsedError;
  String? get deskripsi => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_kurikulum')
  String? get namaKurikulum => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MataKuliahModelCopyWith<MataKuliahModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MataKuliahModelCopyWith<$Res> {
  factory $MataKuliahModelCopyWith(
          MataKuliahModel value, $Res Function(MataKuliahModel) then) =
      _$MataKuliahModelCopyWithImpl<$Res, MataKuliahModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'matakuliah_id') int matakuliahId,
      @JsonKey(name: 'kurikulum_id') int kurikulumId,
      @JsonKey(name: 'kode_mk') String kodeMk,
      @JsonKey(name: 'nama_mk') String namaMk,
      int sks,
      @JsonKey(name: 'semester_wajib') int semesterWajib,
      @JsonKey(name: 'tipe_mk') String? tipeMk,
      String? deskripsi,
      @JsonKey(name: 'nama_kurikulum') String? namaKurikulum});
}

/// @nodoc
class _$MataKuliahModelCopyWithImpl<$Res, $Val extends MataKuliahModel>
    implements $MataKuliahModelCopyWith<$Res> {
  _$MataKuliahModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matakuliahId = null,
    Object? kurikulumId = null,
    Object? kodeMk = null,
    Object? namaMk = null,
    Object? sks = null,
    Object? semesterWajib = null,
    Object? tipeMk = freezed,
    Object? deskripsi = freezed,
    Object? namaKurikulum = freezed,
  }) {
    return _then(_value.copyWith(
      matakuliahId: null == matakuliahId
          ? _value.matakuliahId
          : matakuliahId // ignore: cast_nullable_to_non_nullable
              as int,
      kurikulumId: null == kurikulumId
          ? _value.kurikulumId
          : kurikulumId // ignore: cast_nullable_to_non_nullable
              as int,
      kodeMk: null == kodeMk
          ? _value.kodeMk
          : kodeMk // ignore: cast_nullable_to_non_nullable
              as String,
      namaMk: null == namaMk
          ? _value.namaMk
          : namaMk // ignore: cast_nullable_to_non_nullable
              as String,
      sks: null == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int,
      semesterWajib: null == semesterWajib
          ? _value.semesterWajib
          : semesterWajib // ignore: cast_nullable_to_non_nullable
              as int,
      tipeMk: freezed == tipeMk
          ? _value.tipeMk
          : tipeMk // ignore: cast_nullable_to_non_nullable
              as String?,
      deskripsi: freezed == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String?,
      namaKurikulum: freezed == namaKurikulum
          ? _value.namaKurikulum
          : namaKurikulum // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MataKuliahModelImplCopyWith<$Res>
    implements $MataKuliahModelCopyWith<$Res> {
  factory _$$MataKuliahModelImplCopyWith(_$MataKuliahModelImpl value,
          $Res Function(_$MataKuliahModelImpl) then) =
      __$$MataKuliahModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'matakuliah_id') int matakuliahId,
      @JsonKey(name: 'kurikulum_id') int kurikulumId,
      @JsonKey(name: 'kode_mk') String kodeMk,
      @JsonKey(name: 'nama_mk') String namaMk,
      int sks,
      @JsonKey(name: 'semester_wajib') int semesterWajib,
      @JsonKey(name: 'tipe_mk') String? tipeMk,
      String? deskripsi,
      @JsonKey(name: 'nama_kurikulum') String? namaKurikulum});
}

/// @nodoc
class __$$MataKuliahModelImplCopyWithImpl<$Res>
    extends _$MataKuliahModelCopyWithImpl<$Res, _$MataKuliahModelImpl>
    implements _$$MataKuliahModelImplCopyWith<$Res> {
  __$$MataKuliahModelImplCopyWithImpl(
      _$MataKuliahModelImpl _value, $Res Function(_$MataKuliahModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matakuliahId = null,
    Object? kurikulumId = null,
    Object? kodeMk = null,
    Object? namaMk = null,
    Object? sks = null,
    Object? semesterWajib = null,
    Object? tipeMk = freezed,
    Object? deskripsi = freezed,
    Object? namaKurikulum = freezed,
  }) {
    return _then(_$MataKuliahModelImpl(
      matakuliahId: null == matakuliahId
          ? _value.matakuliahId
          : matakuliahId // ignore: cast_nullable_to_non_nullable
              as int,
      kurikulumId: null == kurikulumId
          ? _value.kurikulumId
          : kurikulumId // ignore: cast_nullable_to_non_nullable
              as int,
      kodeMk: null == kodeMk
          ? _value.kodeMk
          : kodeMk // ignore: cast_nullable_to_non_nullable
              as String,
      namaMk: null == namaMk
          ? _value.namaMk
          : namaMk // ignore: cast_nullable_to_non_nullable
              as String,
      sks: null == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int,
      semesterWajib: null == semesterWajib
          ? _value.semesterWajib
          : semesterWajib // ignore: cast_nullable_to_non_nullable
              as int,
      tipeMk: freezed == tipeMk
          ? _value.tipeMk
          : tipeMk // ignore: cast_nullable_to_non_nullable
              as String?,
      deskripsi: freezed == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String?,
      namaKurikulum: freezed == namaKurikulum
          ? _value.namaKurikulum
          : namaKurikulum // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MataKuliahModelImpl extends _MataKuliahModel {
  const _$MataKuliahModelImpl(
      {@JsonKey(name: 'matakuliah_id') required this.matakuliahId,
      @JsonKey(name: 'kurikulum_id') required this.kurikulumId,
      @JsonKey(name: 'kode_mk') required this.kodeMk,
      @JsonKey(name: 'nama_mk') required this.namaMk,
      required this.sks,
      @JsonKey(name: 'semester_wajib') required this.semesterWajib,
      @JsonKey(name: 'tipe_mk') this.tipeMk,
      this.deskripsi,
      @JsonKey(name: 'nama_kurikulum') this.namaKurikulum})
      : super._();

  factory _$MataKuliahModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MataKuliahModelImplFromJson(json);

  @override
  @JsonKey(name: 'matakuliah_id')
  final int matakuliahId;
  @override
  @JsonKey(name: 'kurikulum_id')
  final int kurikulumId;
  @override
  @JsonKey(name: 'kode_mk')
  final String kodeMk;
  @override
  @JsonKey(name: 'nama_mk')
  final String namaMk;
  @override
  final int sks;
  @override
  @JsonKey(name: 'semester_wajib')
  final int semesterWajib;
  @override
  @JsonKey(name: 'tipe_mk')
  final String? tipeMk;
  @override
  final String? deskripsi;
  @override
  @JsonKey(name: 'nama_kurikulum')
  final String? namaKurikulum;

  @override
  String toString() {
    return 'MataKuliahModel(matakuliahId: $matakuliahId, kurikulumId: $kurikulumId, kodeMk: $kodeMk, namaMk: $namaMk, sks: $sks, semesterWajib: $semesterWajib, tipeMk: $tipeMk, deskripsi: $deskripsi, namaKurikulum: $namaKurikulum)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MataKuliahModelImpl &&
            (identical(other.matakuliahId, matakuliahId) ||
                other.matakuliahId == matakuliahId) &&
            (identical(other.kurikulumId, kurikulumId) ||
                other.kurikulumId == kurikulumId) &&
            (identical(other.kodeMk, kodeMk) || other.kodeMk == kodeMk) &&
            (identical(other.namaMk, namaMk) || other.namaMk == namaMk) &&
            (identical(other.sks, sks) || other.sks == sks) &&
            (identical(other.semesterWajib, semesterWajib) ||
                other.semesterWajib == semesterWajib) &&
            (identical(other.tipeMk, tipeMk) || other.tipeMk == tipeMk) &&
            (identical(other.deskripsi, deskripsi) ||
                other.deskripsi == deskripsi) &&
            (identical(other.namaKurikulum, namaKurikulum) ||
                other.namaKurikulum == namaKurikulum));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, matakuliahId, kurikulumId,
      kodeMk, namaMk, sks, semesterWajib, tipeMk, deskripsi, namaKurikulum);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MataKuliahModelImplCopyWith<_$MataKuliahModelImpl> get copyWith =>
      __$$MataKuliahModelImplCopyWithImpl<_$MataKuliahModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MataKuliahModelImplToJson(
      this,
    );
  }
}

abstract class _MataKuliahModel extends MataKuliahModel {
  const factory _MataKuliahModel(
          {@JsonKey(name: 'matakuliah_id') required final int matakuliahId,
          @JsonKey(name: 'kurikulum_id') required final int kurikulumId,
          @JsonKey(name: 'kode_mk') required final String kodeMk,
          @JsonKey(name: 'nama_mk') required final String namaMk,
          required final int sks,
          @JsonKey(name: 'semester_wajib') required final int semesterWajib,
          @JsonKey(name: 'tipe_mk') final String? tipeMk,
          final String? deskripsi,
          @JsonKey(name: 'nama_kurikulum') final String? namaKurikulum}) =
      _$MataKuliahModelImpl;
  const _MataKuliahModel._() : super._();

  factory _MataKuliahModel.fromJson(Map<String, dynamic> json) =
      _$MataKuliahModelImpl.fromJson;

  @override
  @JsonKey(name: 'matakuliah_id')
  int get matakuliahId;
  @override
  @JsonKey(name: 'kurikulum_id')
  int get kurikulumId;
  @override
  @JsonKey(name: 'kode_mk')
  String get kodeMk;
  @override
  @JsonKey(name: 'nama_mk')
  String get namaMk;
  @override
  int get sks;
  @override
  @JsonKey(name: 'semester_wajib')
  int get semesterWajib;
  @override
  @JsonKey(name: 'tipe_mk')
  String? get tipeMk;
  @override
  String? get deskripsi;
  @override
  @JsonKey(name: 'nama_kurikulum')
  String? get namaKurikulum;
  @override
  @JsonKey(ignore: true)
  _$$MataKuliahModelImplCopyWith<_$MataKuliahModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MataKuliahResponse _$MataKuliahResponseFromJson(Map<String, dynamic> json) {
  return _MataKuliahResponse.fromJson(json);
}

/// @nodoc
mixin _$MataKuliahResponse {
  List<MataKuliahModel> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MataKuliahResponseCopyWith<MataKuliahResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MataKuliahResponseCopyWith<$Res> {
  factory $MataKuliahResponseCopyWith(
          MataKuliahResponse value, $Res Function(MataKuliahResponse) then) =
      _$MataKuliahResponseCopyWithImpl<$Res, MataKuliahResponse>;
  @useResult
  $Res call({List<MataKuliahModel> data, String message});
}

/// @nodoc
class _$MataKuliahResponseCopyWithImpl<$Res, $Val extends MataKuliahResponse>
    implements $MataKuliahResponseCopyWith<$Res> {
  _$MataKuliahResponseCopyWithImpl(this._value, this._then);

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
              as List<MataKuliahModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MataKuliahResponseImplCopyWith<$Res>
    implements $MataKuliahResponseCopyWith<$Res> {
  factory _$$MataKuliahResponseImplCopyWith(_$MataKuliahResponseImpl value,
          $Res Function(_$MataKuliahResponseImpl) then) =
      __$$MataKuliahResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<MataKuliahModel> data, String message});
}

/// @nodoc
class __$$MataKuliahResponseImplCopyWithImpl<$Res>
    extends _$MataKuliahResponseCopyWithImpl<$Res, _$MataKuliahResponseImpl>
    implements _$$MataKuliahResponseImplCopyWith<$Res> {
  __$$MataKuliahResponseImplCopyWithImpl(_$MataKuliahResponseImpl _value,
      $Res Function(_$MataKuliahResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$MataKuliahResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<MataKuliahModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MataKuliahResponseImpl implements _MataKuliahResponse {
  const _$MataKuliahResponseImpl(
      {required final List<MataKuliahModel> data, required this.message})
      : _data = data;

  factory _$MataKuliahResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MataKuliahResponseImplFromJson(json);

  final List<MataKuliahModel> _data;
  @override
  List<MataKuliahModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final String message;

  @override
  String toString() {
    return 'MataKuliahResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MataKuliahResponseImpl &&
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
  _$$MataKuliahResponseImplCopyWith<_$MataKuliahResponseImpl> get copyWith =>
      __$$MataKuliahResponseImplCopyWithImpl<_$MataKuliahResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MataKuliahResponseImplToJson(
      this,
    );
  }
}

abstract class _MataKuliahResponse implements MataKuliahResponse {
  const factory _MataKuliahResponse(
      {required final List<MataKuliahModel> data,
      required final String message}) = _$MataKuliahResponseImpl;

  factory _MataKuliahResponse.fromJson(Map<String, dynamic> json) =
      _$MataKuliahResponseImpl.fromJson;

  @override
  List<MataKuliahModel> get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$MataKuliahResponseImplCopyWith<_$MataKuliahResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SingleMataKuliahResponse _$SingleMataKuliahResponseFromJson(
    Map<String, dynamic> json) {
  return _SingleMataKuliahResponse.fromJson(json);
}

/// @nodoc
mixin _$SingleMataKuliahResponse {
  MataKuliahModel get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SingleMataKuliahResponseCopyWith<SingleMataKuliahResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SingleMataKuliahResponseCopyWith<$Res> {
  factory $SingleMataKuliahResponseCopyWith(SingleMataKuliahResponse value,
          $Res Function(SingleMataKuliahResponse) then) =
      _$SingleMataKuliahResponseCopyWithImpl<$Res, SingleMataKuliahResponse>;
  @useResult
  $Res call({MataKuliahModel data, String message});

  $MataKuliahModelCopyWith<$Res> get data;
}

/// @nodoc
class _$SingleMataKuliahResponseCopyWithImpl<$Res,
        $Val extends SingleMataKuliahResponse>
    implements $SingleMataKuliahResponseCopyWith<$Res> {
  _$SingleMataKuliahResponseCopyWithImpl(this._value, this._then);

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
              as MataKuliahModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MataKuliahModelCopyWith<$Res> get data {
    return $MataKuliahModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SingleMataKuliahResponseImplCopyWith<$Res>
    implements $SingleMataKuliahResponseCopyWith<$Res> {
  factory _$$SingleMataKuliahResponseImplCopyWith(
          _$SingleMataKuliahResponseImpl value,
          $Res Function(_$SingleMataKuliahResponseImpl) then) =
      __$$SingleMataKuliahResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({MataKuliahModel data, String message});

  @override
  $MataKuliahModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$SingleMataKuliahResponseImplCopyWithImpl<$Res>
    extends _$SingleMataKuliahResponseCopyWithImpl<$Res,
        _$SingleMataKuliahResponseImpl>
    implements _$$SingleMataKuliahResponseImplCopyWith<$Res> {
  __$$SingleMataKuliahResponseImplCopyWithImpl(
      _$SingleMataKuliahResponseImpl _value,
      $Res Function(_$SingleMataKuliahResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$SingleMataKuliahResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as MataKuliahModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SingleMataKuliahResponseImpl implements _SingleMataKuliahResponse {
  const _$SingleMataKuliahResponseImpl(
      {required this.data, required this.message});

  factory _$SingleMataKuliahResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SingleMataKuliahResponseImplFromJson(json);

  @override
  final MataKuliahModel data;
  @override
  final String message;

  @override
  String toString() {
    return 'SingleMataKuliahResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SingleMataKuliahResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SingleMataKuliahResponseImplCopyWith<_$SingleMataKuliahResponseImpl>
      get copyWith => __$$SingleMataKuliahResponseImplCopyWithImpl<
          _$SingleMataKuliahResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SingleMataKuliahResponseImplToJson(
      this,
    );
  }
}

abstract class _SingleMataKuliahResponse implements SingleMataKuliahResponse {
  const factory _SingleMataKuliahResponse(
      {required final MataKuliahModel data,
      required final String message}) = _$SingleMataKuliahResponseImpl;

  factory _SingleMataKuliahResponse.fromJson(Map<String, dynamic> json) =
      _$SingleMataKuliahResponseImpl.fromJson;

  @override
  MataKuliahModel get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$SingleMataKuliahResponseImplCopyWith<_$SingleMataKuliahResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
