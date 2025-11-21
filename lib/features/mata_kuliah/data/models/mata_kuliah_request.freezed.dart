// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mata_kuliah_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MataKuliahRequest _$MataKuliahRequestFromJson(Map<String, dynamic> json) {
  return _MataKuliahRequest.fromJson(json);
}

/// @nodoc
mixin _$MataKuliahRequest {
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
  String get tipeMk => throw _privateConstructorUsedError;
  String? get deskripsi => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MataKuliahRequestCopyWith<MataKuliahRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MataKuliahRequestCopyWith<$Res> {
  factory $MataKuliahRequestCopyWith(
          MataKuliahRequest value, $Res Function(MataKuliahRequest) then) =
      _$MataKuliahRequestCopyWithImpl<$Res, MataKuliahRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'kurikulum_id') int kurikulumId,
      @JsonKey(name: 'kode_mk') String kodeMk,
      @JsonKey(name: 'nama_mk') String namaMk,
      int sks,
      @JsonKey(name: 'semester_wajib') int semesterWajib,
      @JsonKey(name: 'tipe_mk') String tipeMk,
      String? deskripsi});
}

/// @nodoc
class _$MataKuliahRequestCopyWithImpl<$Res, $Val extends MataKuliahRequest>
    implements $MataKuliahRequestCopyWith<$Res> {
  _$MataKuliahRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kurikulumId = null,
    Object? kodeMk = null,
    Object? namaMk = null,
    Object? sks = null,
    Object? semesterWajib = null,
    Object? tipeMk = null,
    Object? deskripsi = freezed,
  }) {
    return _then(_value.copyWith(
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
      tipeMk: null == tipeMk
          ? _value.tipeMk
          : tipeMk // ignore: cast_nullable_to_non_nullable
              as String,
      deskripsi: freezed == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MataKuliahRequestImplCopyWith<$Res>
    implements $MataKuliahRequestCopyWith<$Res> {
  factory _$$MataKuliahRequestImplCopyWith(_$MataKuliahRequestImpl value,
          $Res Function(_$MataKuliahRequestImpl) then) =
      __$$MataKuliahRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'kurikulum_id') int kurikulumId,
      @JsonKey(name: 'kode_mk') String kodeMk,
      @JsonKey(name: 'nama_mk') String namaMk,
      int sks,
      @JsonKey(name: 'semester_wajib') int semesterWajib,
      @JsonKey(name: 'tipe_mk') String tipeMk,
      String? deskripsi});
}

/// @nodoc
class __$$MataKuliahRequestImplCopyWithImpl<$Res>
    extends _$MataKuliahRequestCopyWithImpl<$Res, _$MataKuliahRequestImpl>
    implements _$$MataKuliahRequestImplCopyWith<$Res> {
  __$$MataKuliahRequestImplCopyWithImpl(_$MataKuliahRequestImpl _value,
      $Res Function(_$MataKuliahRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kurikulumId = null,
    Object? kodeMk = null,
    Object? namaMk = null,
    Object? sks = null,
    Object? semesterWajib = null,
    Object? tipeMk = null,
    Object? deskripsi = freezed,
  }) {
    return _then(_$MataKuliahRequestImpl(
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
      tipeMk: null == tipeMk
          ? _value.tipeMk
          : tipeMk // ignore: cast_nullable_to_non_nullable
              as String,
      deskripsi: freezed == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MataKuliahRequestImpl implements _MataKuliahRequest {
  const _$MataKuliahRequestImpl(
      {@JsonKey(name: 'kurikulum_id') required this.kurikulumId,
      @JsonKey(name: 'kode_mk') required this.kodeMk,
      @JsonKey(name: 'nama_mk') required this.namaMk,
      required this.sks,
      @JsonKey(name: 'semester_wajib') required this.semesterWajib,
      @JsonKey(name: 'tipe_mk') required this.tipeMk,
      this.deskripsi});

  factory _$MataKuliahRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$MataKuliahRequestImplFromJson(json);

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
  final String tipeMk;
  @override
  final String? deskripsi;

  @override
  String toString() {
    return 'MataKuliahRequest(kurikulumId: $kurikulumId, kodeMk: $kodeMk, namaMk: $namaMk, sks: $sks, semesterWajib: $semesterWajib, tipeMk: $tipeMk, deskripsi: $deskripsi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MataKuliahRequestImpl &&
            (identical(other.kurikulumId, kurikulumId) ||
                other.kurikulumId == kurikulumId) &&
            (identical(other.kodeMk, kodeMk) || other.kodeMk == kodeMk) &&
            (identical(other.namaMk, namaMk) || other.namaMk == namaMk) &&
            (identical(other.sks, sks) || other.sks == sks) &&
            (identical(other.semesterWajib, semesterWajib) ||
                other.semesterWajib == semesterWajib) &&
            (identical(other.tipeMk, tipeMk) || other.tipeMk == tipeMk) &&
            (identical(other.deskripsi, deskripsi) ||
                other.deskripsi == deskripsi));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, kurikulumId, kodeMk, namaMk, sks,
      semesterWajib, tipeMk, deskripsi);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MataKuliahRequestImplCopyWith<_$MataKuliahRequestImpl> get copyWith =>
      __$$MataKuliahRequestImplCopyWithImpl<_$MataKuliahRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MataKuliahRequestImplToJson(
      this,
    );
  }
}

abstract class _MataKuliahRequest implements MataKuliahRequest {
  const factory _MataKuliahRequest(
      {@JsonKey(name: 'kurikulum_id') required final int kurikulumId,
      @JsonKey(name: 'kode_mk') required final String kodeMk,
      @JsonKey(name: 'nama_mk') required final String namaMk,
      required final int sks,
      @JsonKey(name: 'semester_wajib') required final int semesterWajib,
      @JsonKey(name: 'tipe_mk') required final String tipeMk,
      final String? deskripsi}) = _$MataKuliahRequestImpl;

  factory _MataKuliahRequest.fromJson(Map<String, dynamic> json) =
      _$MataKuliahRequestImpl.fromJson;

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
  String get tipeMk;
  @override
  String? get deskripsi;
  @override
  @JsonKey(ignore: true)
  _$$MataKuliahRequestImplCopyWith<_$MataKuliahRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
