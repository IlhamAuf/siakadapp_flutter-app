// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grading_policy_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GradingPolicyModel _$GradingPolicyModelFromJson(Map<String, dynamic> json) {
  return _GradingPolicyModel.fromJson(json);
}

/// @nodoc
mixin _$GradingPolicyModel {
  @JsonKey(name: 'kelas_id')
  int get kelasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'komponen_nilai')
  KomponenNilai get komponenNilai => throw _privateConstructorUsedError;
  @JsonKey(name: 'aturan_presensi')
  AturanPresensi get aturanPresensi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GradingPolicyModelCopyWith<GradingPolicyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GradingPolicyModelCopyWith<$Res> {
  factory $GradingPolicyModelCopyWith(
          GradingPolicyModel value, $Res Function(GradingPolicyModel) then) =
      _$GradingPolicyModelCopyWithImpl<$Res, GradingPolicyModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'kelas_id') int kelasId,
      @JsonKey(name: 'komponen_nilai') KomponenNilai komponenNilai,
      @JsonKey(name: 'aturan_presensi') AturanPresensi aturanPresensi});

  $KomponenNilaiCopyWith<$Res> get komponenNilai;
  $AturanPresensiCopyWith<$Res> get aturanPresensi;
}

/// @nodoc
class _$GradingPolicyModelCopyWithImpl<$Res, $Val extends GradingPolicyModel>
    implements $GradingPolicyModelCopyWith<$Res> {
  _$GradingPolicyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kelasId = null,
    Object? komponenNilai = null,
    Object? aturanPresensi = null,
  }) {
    return _then(_value.copyWith(
      kelasId: null == kelasId
          ? _value.kelasId
          : kelasId // ignore: cast_nullable_to_non_nullable
              as int,
      komponenNilai: null == komponenNilai
          ? _value.komponenNilai
          : komponenNilai // ignore: cast_nullable_to_non_nullable
              as KomponenNilai,
      aturanPresensi: null == aturanPresensi
          ? _value.aturanPresensi
          : aturanPresensi // ignore: cast_nullable_to_non_nullable
              as AturanPresensi,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $KomponenNilaiCopyWith<$Res> get komponenNilai {
    return $KomponenNilaiCopyWith<$Res>(_value.komponenNilai, (value) {
      return _then(_value.copyWith(komponenNilai: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $AturanPresensiCopyWith<$Res> get aturanPresensi {
    return $AturanPresensiCopyWith<$Res>(_value.aturanPresensi, (value) {
      return _then(_value.copyWith(aturanPresensi: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GradingPolicyModelImplCopyWith<$Res>
    implements $GradingPolicyModelCopyWith<$Res> {
  factory _$$GradingPolicyModelImplCopyWith(_$GradingPolicyModelImpl value,
          $Res Function(_$GradingPolicyModelImpl) then) =
      __$$GradingPolicyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'kelas_id') int kelasId,
      @JsonKey(name: 'komponen_nilai') KomponenNilai komponenNilai,
      @JsonKey(name: 'aturan_presensi') AturanPresensi aturanPresensi});

  @override
  $KomponenNilaiCopyWith<$Res> get komponenNilai;
  @override
  $AturanPresensiCopyWith<$Res> get aturanPresensi;
}

/// @nodoc
class __$$GradingPolicyModelImplCopyWithImpl<$Res>
    extends _$GradingPolicyModelCopyWithImpl<$Res, _$GradingPolicyModelImpl>
    implements _$$GradingPolicyModelImplCopyWith<$Res> {
  __$$GradingPolicyModelImplCopyWithImpl(_$GradingPolicyModelImpl _value,
      $Res Function(_$GradingPolicyModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kelasId = null,
    Object? komponenNilai = null,
    Object? aturanPresensi = null,
  }) {
    return _then(_$GradingPolicyModelImpl(
      kelasId: null == kelasId
          ? _value.kelasId
          : kelasId // ignore: cast_nullable_to_non_nullable
              as int,
      komponenNilai: null == komponenNilai
          ? _value.komponenNilai
          : komponenNilai // ignore: cast_nullable_to_non_nullable
              as KomponenNilai,
      aturanPresensi: null == aturanPresensi
          ? _value.aturanPresensi
          : aturanPresensi // ignore: cast_nullable_to_non_nullable
              as AturanPresensi,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GradingPolicyModelImpl implements _GradingPolicyModel {
  const _$GradingPolicyModelImpl(
      {@JsonKey(name: 'kelas_id') required this.kelasId,
      @JsonKey(name: 'komponen_nilai') required this.komponenNilai,
      @JsonKey(name: 'aturan_presensi') required this.aturanPresensi});

  factory _$GradingPolicyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GradingPolicyModelImplFromJson(json);

  @override
  @JsonKey(name: 'kelas_id')
  final int kelasId;
  @override
  @JsonKey(name: 'komponen_nilai')
  final KomponenNilai komponenNilai;
  @override
  @JsonKey(name: 'aturan_presensi')
  final AturanPresensi aturanPresensi;

  @override
  String toString() {
    return 'GradingPolicyModel(kelasId: $kelasId, komponenNilai: $komponenNilai, aturanPresensi: $aturanPresensi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GradingPolicyModelImpl &&
            (identical(other.kelasId, kelasId) || other.kelasId == kelasId) &&
            (identical(other.komponenNilai, komponenNilai) ||
                other.komponenNilai == komponenNilai) &&
            (identical(other.aturanPresensi, aturanPresensi) ||
                other.aturanPresensi == aturanPresensi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, kelasId, komponenNilai, aturanPresensi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GradingPolicyModelImplCopyWith<_$GradingPolicyModelImpl> get copyWith =>
      __$$GradingPolicyModelImplCopyWithImpl<_$GradingPolicyModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GradingPolicyModelImplToJson(
      this,
    );
  }
}

abstract class _GradingPolicyModel implements GradingPolicyModel {
  const factory _GradingPolicyModel(
      {@JsonKey(name: 'kelas_id') required final int kelasId,
      @JsonKey(name: 'komponen_nilai')
      required final KomponenNilai komponenNilai,
      @JsonKey(name: 'aturan_presensi')
      required final AturanPresensi aturanPresensi}) = _$GradingPolicyModelImpl;

  factory _GradingPolicyModel.fromJson(Map<String, dynamic> json) =
      _$GradingPolicyModelImpl.fromJson;

  @override
  @JsonKey(name: 'kelas_id')
  int get kelasId;
  @override
  @JsonKey(name: 'komponen_nilai')
  KomponenNilai get komponenNilai;
  @override
  @JsonKey(name: 'aturan_presensi')
  AturanPresensi get aturanPresensi;
  @override
  @JsonKey(ignore: true)
  _$$GradingPolicyModelImplCopyWith<_$GradingPolicyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

KomponenNilai _$KomponenNilaiFromJson(Map<String, dynamic> json) {
  return _KomponenNilai.fromJson(json);
}

/// @nodoc
mixin _$KomponenNilai {
  double get tugas => throw _privateConstructorUsedError;
  double get uts => throw _privateConstructorUsedError;
  double get uas => throw _privateConstructorUsedError;
  double get presensi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KomponenNilaiCopyWith<KomponenNilai> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KomponenNilaiCopyWith<$Res> {
  factory $KomponenNilaiCopyWith(
          KomponenNilai value, $Res Function(KomponenNilai) then) =
      _$KomponenNilaiCopyWithImpl<$Res, KomponenNilai>;
  @useResult
  $Res call({double tugas, double uts, double uas, double presensi});
}

/// @nodoc
class _$KomponenNilaiCopyWithImpl<$Res, $Val extends KomponenNilai>
    implements $KomponenNilaiCopyWith<$Res> {
  _$KomponenNilaiCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tugas = null,
    Object? uts = null,
    Object? uas = null,
    Object? presensi = null,
  }) {
    return _then(_value.copyWith(
      tugas: null == tugas
          ? _value.tugas
          : tugas // ignore: cast_nullable_to_non_nullable
              as double,
      uts: null == uts
          ? _value.uts
          : uts // ignore: cast_nullable_to_non_nullable
              as double,
      uas: null == uas
          ? _value.uas
          : uas // ignore: cast_nullable_to_non_nullable
              as double,
      presensi: null == presensi
          ? _value.presensi
          : presensi // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KomponenNilaiImplCopyWith<$Res>
    implements $KomponenNilaiCopyWith<$Res> {
  factory _$$KomponenNilaiImplCopyWith(
          _$KomponenNilaiImpl value, $Res Function(_$KomponenNilaiImpl) then) =
      __$$KomponenNilaiImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double tugas, double uts, double uas, double presensi});
}

/// @nodoc
class __$$KomponenNilaiImplCopyWithImpl<$Res>
    extends _$KomponenNilaiCopyWithImpl<$Res, _$KomponenNilaiImpl>
    implements _$$KomponenNilaiImplCopyWith<$Res> {
  __$$KomponenNilaiImplCopyWithImpl(
      _$KomponenNilaiImpl _value, $Res Function(_$KomponenNilaiImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tugas = null,
    Object? uts = null,
    Object? uas = null,
    Object? presensi = null,
  }) {
    return _then(_$KomponenNilaiImpl(
      tugas: null == tugas
          ? _value.tugas
          : tugas // ignore: cast_nullable_to_non_nullable
              as double,
      uts: null == uts
          ? _value.uts
          : uts // ignore: cast_nullable_to_non_nullable
              as double,
      uas: null == uas
          ? _value.uas
          : uas // ignore: cast_nullable_to_non_nullable
              as double,
      presensi: null == presensi
          ? _value.presensi
          : presensi // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KomponenNilaiImpl implements _KomponenNilai {
  const _$KomponenNilaiImpl(
      {required this.tugas,
      required this.uts,
      required this.uas,
      required this.presensi});

  factory _$KomponenNilaiImpl.fromJson(Map<String, dynamic> json) =>
      _$$KomponenNilaiImplFromJson(json);

  @override
  final double tugas;
  @override
  final double uts;
  @override
  final double uas;
  @override
  final double presensi;

  @override
  String toString() {
    return 'KomponenNilai(tugas: $tugas, uts: $uts, uas: $uas, presensi: $presensi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KomponenNilaiImpl &&
            (identical(other.tugas, tugas) || other.tugas == tugas) &&
            (identical(other.uts, uts) || other.uts == uts) &&
            (identical(other.uas, uas) || other.uas == uas) &&
            (identical(other.presensi, presensi) ||
                other.presensi == presensi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, tugas, uts, uas, presensi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KomponenNilaiImplCopyWith<_$KomponenNilaiImpl> get copyWith =>
      __$$KomponenNilaiImplCopyWithImpl<_$KomponenNilaiImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KomponenNilaiImplToJson(
      this,
    );
  }
}

abstract class _KomponenNilai implements KomponenNilai {
  const factory _KomponenNilai(
      {required final double tugas,
      required final double uts,
      required final double uas,
      required final double presensi}) = _$KomponenNilaiImpl;

  factory _KomponenNilai.fromJson(Map<String, dynamic> json) =
      _$KomponenNilaiImpl.fromJson;

  @override
  double get tugas;
  @override
  double get uts;
  @override
  double get uas;
  @override
  double get presensi;
  @override
  @JsonKey(ignore: true)
  _$$KomponenNilaiImplCopyWith<_$KomponenNilaiImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AturanPresensi _$AturanPresensiFromJson(Map<String, dynamic> json) {
  return _AturanPresensi.fromJson(json);
}

/// @nodoc
mixin _$AturanPresensi {
  @JsonKey(name: 'sakit_val')
  int get sakitVal => throw _privateConstructorUsedError;
  @JsonKey(name: 'izin_val')
  int get izinVal => throw _privateConstructorUsedError;
  @JsonKey(name: 'alpha_val')
  int get alphaVal => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_kehadiran')
  int? get minKehadiran => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AturanPresensiCopyWith<AturanPresensi> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AturanPresensiCopyWith<$Res> {
  factory $AturanPresensiCopyWith(
          AturanPresensi value, $Res Function(AturanPresensi) then) =
      _$AturanPresensiCopyWithImpl<$Res, AturanPresensi>;
  @useResult
  $Res call(
      {@JsonKey(name: 'sakit_val') int sakitVal,
      @JsonKey(name: 'izin_val') int izinVal,
      @JsonKey(name: 'alpha_val') int alphaVal,
      @JsonKey(name: 'min_kehadiran') int? minKehadiran});
}

/// @nodoc
class _$AturanPresensiCopyWithImpl<$Res, $Val extends AturanPresensi>
    implements $AturanPresensiCopyWith<$Res> {
  _$AturanPresensiCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sakitVal = null,
    Object? izinVal = null,
    Object? alphaVal = null,
    Object? minKehadiran = freezed,
  }) {
    return _then(_value.copyWith(
      sakitVal: null == sakitVal
          ? _value.sakitVal
          : sakitVal // ignore: cast_nullable_to_non_nullable
              as int,
      izinVal: null == izinVal
          ? _value.izinVal
          : izinVal // ignore: cast_nullable_to_non_nullable
              as int,
      alphaVal: null == alphaVal
          ? _value.alphaVal
          : alphaVal // ignore: cast_nullable_to_non_nullable
              as int,
      minKehadiran: freezed == minKehadiran
          ? _value.minKehadiran
          : minKehadiran // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AturanPresensiImplCopyWith<$Res>
    implements $AturanPresensiCopyWith<$Res> {
  factory _$$AturanPresensiImplCopyWith(_$AturanPresensiImpl value,
          $Res Function(_$AturanPresensiImpl) then) =
      __$$AturanPresensiImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'sakit_val') int sakitVal,
      @JsonKey(name: 'izin_val') int izinVal,
      @JsonKey(name: 'alpha_val') int alphaVal,
      @JsonKey(name: 'min_kehadiran') int? minKehadiran});
}

/// @nodoc
class __$$AturanPresensiImplCopyWithImpl<$Res>
    extends _$AturanPresensiCopyWithImpl<$Res, _$AturanPresensiImpl>
    implements _$$AturanPresensiImplCopyWith<$Res> {
  __$$AturanPresensiImplCopyWithImpl(
      _$AturanPresensiImpl _value, $Res Function(_$AturanPresensiImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sakitVal = null,
    Object? izinVal = null,
    Object? alphaVal = null,
    Object? minKehadiran = freezed,
  }) {
    return _then(_$AturanPresensiImpl(
      sakitVal: null == sakitVal
          ? _value.sakitVal
          : sakitVal // ignore: cast_nullable_to_non_nullable
              as int,
      izinVal: null == izinVal
          ? _value.izinVal
          : izinVal // ignore: cast_nullable_to_non_nullable
              as int,
      alphaVal: null == alphaVal
          ? _value.alphaVal
          : alphaVal // ignore: cast_nullable_to_non_nullable
              as int,
      minKehadiran: freezed == minKehadiran
          ? _value.minKehadiran
          : minKehadiran // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AturanPresensiImpl implements _AturanPresensi {
  const _$AturanPresensiImpl(
      {@JsonKey(name: 'sakit_val') required this.sakitVal,
      @JsonKey(name: 'izin_val') required this.izinVal,
      @JsonKey(name: 'alpha_val') required this.alphaVal,
      @JsonKey(name: 'min_kehadiran') this.minKehadiran});

  factory _$AturanPresensiImpl.fromJson(Map<String, dynamic> json) =>
      _$$AturanPresensiImplFromJson(json);

  @override
  @JsonKey(name: 'sakit_val')
  final int sakitVal;
  @override
  @JsonKey(name: 'izin_val')
  final int izinVal;
  @override
  @JsonKey(name: 'alpha_val')
  final int alphaVal;
  @override
  @JsonKey(name: 'min_kehadiran')
  final int? minKehadiran;

  @override
  String toString() {
    return 'AturanPresensi(sakitVal: $sakitVal, izinVal: $izinVal, alphaVal: $alphaVal, minKehadiran: $minKehadiran)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AturanPresensiImpl &&
            (identical(other.sakitVal, sakitVal) ||
                other.sakitVal == sakitVal) &&
            (identical(other.izinVal, izinVal) || other.izinVal == izinVal) &&
            (identical(other.alphaVal, alphaVal) ||
                other.alphaVal == alphaVal) &&
            (identical(other.minKehadiran, minKehadiran) ||
                other.minKehadiran == minKehadiran));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sakitVal, izinVal, alphaVal, minKehadiran);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AturanPresensiImplCopyWith<_$AturanPresensiImpl> get copyWith =>
      __$$AturanPresensiImplCopyWithImpl<_$AturanPresensiImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AturanPresensiImplToJson(
      this,
    );
  }
}

abstract class _AturanPresensi implements AturanPresensi {
  const factory _AturanPresensi(
          {@JsonKey(name: 'sakit_val') required final int sakitVal,
          @JsonKey(name: 'izin_val') required final int izinVal,
          @JsonKey(name: 'alpha_val') required final int alphaVal,
          @JsonKey(name: 'min_kehadiran') final int? minKehadiran}) =
      _$AturanPresensiImpl;

  factory _AturanPresensi.fromJson(Map<String, dynamic> json) =
      _$AturanPresensiImpl.fromJson;

  @override
  @JsonKey(name: 'sakit_val')
  int get sakitVal;
  @override
  @JsonKey(name: 'izin_val')
  int get izinVal;
  @override
  @JsonKey(name: 'alpha_val')
  int get alphaVal;
  @override
  @JsonKey(name: 'min_kehadiran')
  int? get minKehadiran;
  @override
  @JsonKey(ignore: true)
  _$$AturanPresensiImplCopyWith<_$AturanPresensiImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
