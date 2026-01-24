// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pertemuan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PertemuanModel _$PertemuanModelFromJson(Map<String, dynamic> json) {
  return _PertemuanModel.fromJson(json);
}

/// @nodoc
mixin _$PertemuanModel {
  @JsonKey(name: 'pertemuan_id')
  int get pertemuanId => throw _privateConstructorUsedError;
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe => throw _privateConstructorUsedError;
  @JsonKey(name: 'kelas_id')
  int get kelasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_kelas')
  String get namaKelas => throw _privateConstructorUsedError;
  @JsonKey(name: 'mata_kuliah')
  String get mataKuliah => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_mk')
  String get kodeMk => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'waktu_mulai')
  String get waktuMulai => throw _privateConstructorUsedError;
  @JsonKey(name: 'window_selesai')
  String get windowSelesai => throw _privateConstructorUsedError;
  @JsonKey(name: 'time_remaining_minutes')
  int get timeRemainingMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_attend')
  bool get canAttend => throw _privateConstructorUsedError;
  @JsonKey(name: 'already_attended')
  bool get alreadyAttended => throw _privateConstructorUsedError;
  @JsonKey(name: 'topik_materi')
  String? get topikMateri => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PertemuanModelCopyWith<PertemuanModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PertemuanModelCopyWith<$Res> {
  factory $PertemuanModelCopyWith(
          PertemuanModel value, $Res Function(PertemuanModel) then) =
      _$PertemuanModelCopyWithImpl<$Res, PertemuanModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'pertemuan_id') int pertemuanId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      @JsonKey(name: 'kelas_id') int kelasId,
      @JsonKey(name: 'nama_kelas') String namaKelas,
      @JsonKey(name: 'mata_kuliah') String mataKuliah,
      @JsonKey(name: 'kode_mk') String kodeMk,
      String status,
      @JsonKey(name: 'waktu_mulai') String waktuMulai,
      @JsonKey(name: 'window_selesai') String windowSelesai,
      @JsonKey(name: 'time_remaining_minutes') int timeRemainingMinutes,
      @JsonKey(name: 'can_attend') bool canAttend,
      @JsonKey(name: 'already_attended') bool alreadyAttended,
      @JsonKey(name: 'topik_materi') String? topikMateri});
}

/// @nodoc
class _$PertemuanModelCopyWithImpl<$Res, $Val extends PertemuanModel>
    implements $PertemuanModelCopyWith<$Res> {
  _$PertemuanModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pertemuanId = null,
    Object? pertemuanKe = null,
    Object? kelasId = null,
    Object? namaKelas = null,
    Object? mataKuliah = null,
    Object? kodeMk = null,
    Object? status = null,
    Object? waktuMulai = null,
    Object? windowSelesai = null,
    Object? timeRemainingMinutes = null,
    Object? canAttend = null,
    Object? alreadyAttended = null,
    Object? topikMateri = freezed,
  }) {
    return _then(_value.copyWith(
      pertemuanId: null == pertemuanId
          ? _value.pertemuanId
          : pertemuanId // ignore: cast_nullable_to_non_nullable
              as int,
      pertemuanKe: null == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int,
      kelasId: null == kelasId
          ? _value.kelasId
          : kelasId // ignore: cast_nullable_to_non_nullable
              as int,
      namaKelas: null == namaKelas
          ? _value.namaKelas
          : namaKelas // ignore: cast_nullable_to_non_nullable
              as String,
      mataKuliah: null == mataKuliah
          ? _value.mataKuliah
          : mataKuliah // ignore: cast_nullable_to_non_nullable
              as String,
      kodeMk: null == kodeMk
          ? _value.kodeMk
          : kodeMk // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      waktuMulai: null == waktuMulai
          ? _value.waktuMulai
          : waktuMulai // ignore: cast_nullable_to_non_nullable
              as String,
      windowSelesai: null == windowSelesai
          ? _value.windowSelesai
          : windowSelesai // ignore: cast_nullable_to_non_nullable
              as String,
      timeRemainingMinutes: null == timeRemainingMinutes
          ? _value.timeRemainingMinutes
          : timeRemainingMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      canAttend: null == canAttend
          ? _value.canAttend
          : canAttend // ignore: cast_nullable_to_non_nullable
              as bool,
      alreadyAttended: null == alreadyAttended
          ? _value.alreadyAttended
          : alreadyAttended // ignore: cast_nullable_to_non_nullable
              as bool,
      topikMateri: freezed == topikMateri
          ? _value.topikMateri
          : topikMateri // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PertemuanModelImplCopyWith<$Res>
    implements $PertemuanModelCopyWith<$Res> {
  factory _$$PertemuanModelImplCopyWith(_$PertemuanModelImpl value,
          $Res Function(_$PertemuanModelImpl) then) =
      __$$PertemuanModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pertemuan_id') int pertemuanId,
      @JsonKey(name: 'pertemuan_ke') int pertemuanKe,
      @JsonKey(name: 'kelas_id') int kelasId,
      @JsonKey(name: 'nama_kelas') String namaKelas,
      @JsonKey(name: 'mata_kuliah') String mataKuliah,
      @JsonKey(name: 'kode_mk') String kodeMk,
      String status,
      @JsonKey(name: 'waktu_mulai') String waktuMulai,
      @JsonKey(name: 'window_selesai') String windowSelesai,
      @JsonKey(name: 'time_remaining_minutes') int timeRemainingMinutes,
      @JsonKey(name: 'can_attend') bool canAttend,
      @JsonKey(name: 'already_attended') bool alreadyAttended,
      @JsonKey(name: 'topik_materi') String? topikMateri});
}

/// @nodoc
class __$$PertemuanModelImplCopyWithImpl<$Res>
    extends _$PertemuanModelCopyWithImpl<$Res, _$PertemuanModelImpl>
    implements _$$PertemuanModelImplCopyWith<$Res> {
  __$$PertemuanModelImplCopyWithImpl(
      _$PertemuanModelImpl _value, $Res Function(_$PertemuanModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pertemuanId = null,
    Object? pertemuanKe = null,
    Object? kelasId = null,
    Object? namaKelas = null,
    Object? mataKuliah = null,
    Object? kodeMk = null,
    Object? status = null,
    Object? waktuMulai = null,
    Object? windowSelesai = null,
    Object? timeRemainingMinutes = null,
    Object? canAttend = null,
    Object? alreadyAttended = null,
    Object? topikMateri = freezed,
  }) {
    return _then(_$PertemuanModelImpl(
      pertemuanId: null == pertemuanId
          ? _value.pertemuanId
          : pertemuanId // ignore: cast_nullable_to_non_nullable
              as int,
      pertemuanKe: null == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int,
      kelasId: null == kelasId
          ? _value.kelasId
          : kelasId // ignore: cast_nullable_to_non_nullable
              as int,
      namaKelas: null == namaKelas
          ? _value.namaKelas
          : namaKelas // ignore: cast_nullable_to_non_nullable
              as String,
      mataKuliah: null == mataKuliah
          ? _value.mataKuliah
          : mataKuliah // ignore: cast_nullable_to_non_nullable
              as String,
      kodeMk: null == kodeMk
          ? _value.kodeMk
          : kodeMk // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      waktuMulai: null == waktuMulai
          ? _value.waktuMulai
          : waktuMulai // ignore: cast_nullable_to_non_nullable
              as String,
      windowSelesai: null == windowSelesai
          ? _value.windowSelesai
          : windowSelesai // ignore: cast_nullable_to_non_nullable
              as String,
      timeRemainingMinutes: null == timeRemainingMinutes
          ? _value.timeRemainingMinutes
          : timeRemainingMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      canAttend: null == canAttend
          ? _value.canAttend
          : canAttend // ignore: cast_nullable_to_non_nullable
              as bool,
      alreadyAttended: null == alreadyAttended
          ? _value.alreadyAttended
          : alreadyAttended // ignore: cast_nullable_to_non_nullable
              as bool,
      topikMateri: freezed == topikMateri
          ? _value.topikMateri
          : topikMateri // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PertemuanModelImpl implements _PertemuanModel {
  const _$PertemuanModelImpl(
      {@JsonKey(name: 'pertemuan_id') required this.pertemuanId,
      @JsonKey(name: 'pertemuan_ke') required this.pertemuanKe,
      @JsonKey(name: 'kelas_id') required this.kelasId,
      @JsonKey(name: 'nama_kelas') required this.namaKelas,
      @JsonKey(name: 'mata_kuliah') required this.mataKuliah,
      @JsonKey(name: 'kode_mk') required this.kodeMk,
      required this.status,
      @JsonKey(name: 'waktu_mulai') required this.waktuMulai,
      @JsonKey(name: 'window_selesai') required this.windowSelesai,
      @JsonKey(name: 'time_remaining_minutes')
      required this.timeRemainingMinutes,
      @JsonKey(name: 'can_attend') required this.canAttend,
      @JsonKey(name: 'already_attended') required this.alreadyAttended,
      @JsonKey(name: 'topik_materi') this.topikMateri});

  factory _$PertemuanModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PertemuanModelImplFromJson(json);

  @override
  @JsonKey(name: 'pertemuan_id')
  final int pertemuanId;
  @override
  @JsonKey(name: 'pertemuan_ke')
  final int pertemuanKe;
  @override
  @JsonKey(name: 'kelas_id')
  final int kelasId;
  @override
  @JsonKey(name: 'nama_kelas')
  final String namaKelas;
  @override
  @JsonKey(name: 'mata_kuliah')
  final String mataKuliah;
  @override
  @JsonKey(name: 'kode_mk')
  final String kodeMk;
  @override
  final String status;
  @override
  @JsonKey(name: 'waktu_mulai')
  final String waktuMulai;
  @override
  @JsonKey(name: 'window_selesai')
  final String windowSelesai;
  @override
  @JsonKey(name: 'time_remaining_minutes')
  final int timeRemainingMinutes;
  @override
  @JsonKey(name: 'can_attend')
  final bool canAttend;
  @override
  @JsonKey(name: 'already_attended')
  final bool alreadyAttended;
  @override
  @JsonKey(name: 'topik_materi')
  final String? topikMateri;

  @override
  String toString() {
    return 'PertemuanModel(pertemuanId: $pertemuanId, pertemuanKe: $pertemuanKe, kelasId: $kelasId, namaKelas: $namaKelas, mataKuliah: $mataKuliah, kodeMk: $kodeMk, status: $status, waktuMulai: $waktuMulai, windowSelesai: $windowSelesai, timeRemainingMinutes: $timeRemainingMinutes, canAttend: $canAttend, alreadyAttended: $alreadyAttended, topikMateri: $topikMateri)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PertemuanModelImpl &&
            (identical(other.pertemuanId, pertemuanId) ||
                other.pertemuanId == pertemuanId) &&
            (identical(other.pertemuanKe, pertemuanKe) ||
                other.pertemuanKe == pertemuanKe) &&
            (identical(other.kelasId, kelasId) || other.kelasId == kelasId) &&
            (identical(other.namaKelas, namaKelas) ||
                other.namaKelas == namaKelas) &&
            (identical(other.mataKuliah, mataKuliah) ||
                other.mataKuliah == mataKuliah) &&
            (identical(other.kodeMk, kodeMk) || other.kodeMk == kodeMk) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.waktuMulai, waktuMulai) ||
                other.waktuMulai == waktuMulai) &&
            (identical(other.windowSelesai, windowSelesai) ||
                other.windowSelesai == windowSelesai) &&
            (identical(other.timeRemainingMinutes, timeRemainingMinutes) ||
                other.timeRemainingMinutes == timeRemainingMinutes) &&
            (identical(other.canAttend, canAttend) ||
                other.canAttend == canAttend) &&
            (identical(other.alreadyAttended, alreadyAttended) ||
                other.alreadyAttended == alreadyAttended) &&
            (identical(other.topikMateri, topikMateri) ||
                other.topikMateri == topikMateri));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pertemuanId,
      pertemuanKe,
      kelasId,
      namaKelas,
      mataKuliah,
      kodeMk,
      status,
      waktuMulai,
      windowSelesai,
      timeRemainingMinutes,
      canAttend,
      alreadyAttended,
      topikMateri);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PertemuanModelImplCopyWith<_$PertemuanModelImpl> get copyWith =>
      __$$PertemuanModelImplCopyWithImpl<_$PertemuanModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PertemuanModelImplToJson(
      this,
    );
  }
}

abstract class _PertemuanModel implements PertemuanModel {
  const factory _PertemuanModel(
      {@JsonKey(name: 'pertemuan_id') required final int pertemuanId,
      @JsonKey(name: 'pertemuan_ke') required final int pertemuanKe,
      @JsonKey(name: 'kelas_id') required final int kelasId,
      @JsonKey(name: 'nama_kelas') required final String namaKelas,
      @JsonKey(name: 'mata_kuliah') required final String mataKuliah,
      @JsonKey(name: 'kode_mk') required final String kodeMk,
      required final String status,
      @JsonKey(name: 'waktu_mulai') required final String waktuMulai,
      @JsonKey(name: 'window_selesai') required final String windowSelesai,
      @JsonKey(name: 'time_remaining_minutes')
      required final int timeRemainingMinutes,
      @JsonKey(name: 'can_attend') required final bool canAttend,
      @JsonKey(name: 'already_attended') required final bool alreadyAttended,
      @JsonKey(name: 'topik_materi')
      final String? topikMateri}) = _$PertemuanModelImpl;

  factory _PertemuanModel.fromJson(Map<String, dynamic> json) =
      _$PertemuanModelImpl.fromJson;

  @override
  @JsonKey(name: 'pertemuan_id')
  int get pertemuanId;
  @override
  @JsonKey(name: 'pertemuan_ke')
  int get pertemuanKe;
  @override
  @JsonKey(name: 'kelas_id')
  int get kelasId;
  @override
  @JsonKey(name: 'nama_kelas')
  String get namaKelas;
  @override
  @JsonKey(name: 'mata_kuliah')
  String get mataKuliah;
  @override
  @JsonKey(name: 'kode_mk')
  String get kodeMk;
  @override
  String get status;
  @override
  @JsonKey(name: 'waktu_mulai')
  String get waktuMulai;
  @override
  @JsonKey(name: 'window_selesai')
  String get windowSelesai;
  @override
  @JsonKey(name: 'time_remaining_minutes')
  int get timeRemainingMinutes;
  @override
  @JsonKey(name: 'can_attend')
  bool get canAttend;
  @override
  @JsonKey(name: 'already_attended')
  bool get alreadyAttended;
  @override
  @JsonKey(name: 'topik_materi')
  String? get topikMateri;
  @override
  @JsonKey(ignore: true)
  _$$PertemuanModelImplCopyWith<_$PertemuanModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PertemuanListResponse _$PertemuanListResponseFromJson(
    Map<String, dynamic> json) {
  return _PertemuanListResponse.fromJson(json);
}

/// @nodoc
mixin _$PertemuanListResponse {
  String get message => throw _privateConstructorUsedError;
  List<PertemuanModel> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PertemuanListResponseCopyWith<PertemuanListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PertemuanListResponseCopyWith<$Res> {
  factory $PertemuanListResponseCopyWith(PertemuanListResponse value,
          $Res Function(PertemuanListResponse) then) =
      _$PertemuanListResponseCopyWithImpl<$Res, PertemuanListResponse>;
  @useResult
  $Res call({String message, List<PertemuanModel> data});
}

/// @nodoc
class _$PertemuanListResponseCopyWithImpl<$Res,
        $Val extends PertemuanListResponse>
    implements $PertemuanListResponseCopyWith<$Res> {
  _$PertemuanListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PertemuanModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PertemuanListResponseImplCopyWith<$Res>
    implements $PertemuanListResponseCopyWith<$Res> {
  factory _$$PertemuanListResponseImplCopyWith(
          _$PertemuanListResponseImpl value,
          $Res Function(_$PertemuanListResponseImpl) then) =
      __$$PertemuanListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, List<PertemuanModel> data});
}

/// @nodoc
class __$$PertemuanListResponseImplCopyWithImpl<$Res>
    extends _$PertemuanListResponseCopyWithImpl<$Res,
        _$PertemuanListResponseImpl>
    implements _$$PertemuanListResponseImplCopyWith<$Res> {
  __$$PertemuanListResponseImplCopyWithImpl(_$PertemuanListResponseImpl _value,
      $Res Function(_$PertemuanListResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$PertemuanListResponseImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PertemuanModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PertemuanListResponseImpl implements _PertemuanListResponse {
  const _$PertemuanListResponseImpl(
      {this.message = '', final List<PertemuanModel> data = const []})
      : _data = data;

  factory _$PertemuanListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PertemuanListResponseImplFromJson(json);

  @override
  @JsonKey()
  final String message;
  final List<PertemuanModel> _data;
  @override
  @JsonKey()
  List<PertemuanModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'PertemuanListResponse(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PertemuanListResponseImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PertemuanListResponseImplCopyWith<_$PertemuanListResponseImpl>
      get copyWith => __$$PertemuanListResponseImplCopyWithImpl<
          _$PertemuanListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PertemuanListResponseImplToJson(
      this,
    );
  }
}

abstract class _PertemuanListResponse implements PertemuanListResponse {
  const factory _PertemuanListResponse(
      {final String message,
      final List<PertemuanModel> data}) = _$PertemuanListResponseImpl;

  factory _PertemuanListResponse.fromJson(Map<String, dynamic> json) =
      _$PertemuanListResponseImpl.fromJson;

  @override
  String get message;
  @override
  List<PertemuanModel> get data;
  @override
  @JsonKey(ignore: true)
  _$$PertemuanListResponseImplCopyWith<_$PertemuanListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
