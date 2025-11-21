// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kurikulum_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

KurikulumRequest _$KurikulumRequestFromJson(Map<String, dynamic> json) {
  return _KurikulumRequest.fromJson(json);
}

/// @nodoc
mixin _$KurikulumRequest {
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

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KurikulumRequestCopyWith<KurikulumRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KurikulumRequestCopyWith<$Res> {
  factory $KurikulumRequestCopyWith(
          KurikulumRequest value, $Res Function(KurikulumRequest) then) =
      _$KurikulumRequestCopyWithImpl<$Res, KurikulumRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'kode_kurikulum') String kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') String namaKurikulum,
      @JsonKey(name: 'tahun_mulai') int tahunMulai,
      @JsonKey(name: 'status_kurikulum') bool statusKurikulum});
}

/// @nodoc
class _$KurikulumRequestCopyWithImpl<$Res, $Val extends KurikulumRequest>
    implements $KurikulumRequestCopyWith<$Res> {
  _$KurikulumRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? kodeKurikulum = null,
    Object? namaKurikulum = null,
    Object? tahunMulai = null,
    Object? statusKurikulum = null,
  }) {
    return _then(_value.copyWith(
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KurikulumRequestImplCopyWith<$Res>
    implements $KurikulumRequestCopyWith<$Res> {
  factory _$$KurikulumRequestImplCopyWith(_$KurikulumRequestImpl value,
          $Res Function(_$KurikulumRequestImpl) then) =
      __$$KurikulumRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'prodi_id') int prodiId,
      @JsonKey(name: 'kode_kurikulum') String kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') String namaKurikulum,
      @JsonKey(name: 'tahun_mulai') int tahunMulai,
      @JsonKey(name: 'status_kurikulum') bool statusKurikulum});
}

/// @nodoc
class __$$KurikulumRequestImplCopyWithImpl<$Res>
    extends _$KurikulumRequestCopyWithImpl<$Res, _$KurikulumRequestImpl>
    implements _$$KurikulumRequestImplCopyWith<$Res> {
  __$$KurikulumRequestImplCopyWithImpl(_$KurikulumRequestImpl _value,
      $Res Function(_$KurikulumRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prodiId = null,
    Object? kodeKurikulum = null,
    Object? namaKurikulum = null,
    Object? tahunMulai = null,
    Object? statusKurikulum = null,
  }) {
    return _then(_$KurikulumRequestImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KurikulumRequestImpl implements _KurikulumRequest {
  const _$KurikulumRequestImpl(
      {@JsonKey(name: 'prodi_id') required this.prodiId,
      @JsonKey(name: 'kode_kurikulum') required this.kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') required this.namaKurikulum,
      @JsonKey(name: 'tahun_mulai') required this.tahunMulai,
      @JsonKey(name: 'status_kurikulum') required this.statusKurikulum});

  factory _$KurikulumRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$KurikulumRequestImplFromJson(json);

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
  String toString() {
    return 'KurikulumRequest(prodiId: $prodiId, kodeKurikulum: $kodeKurikulum, namaKurikulum: $namaKurikulum, tahunMulai: $tahunMulai, statusKurikulum: $statusKurikulum)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KurikulumRequestImpl &&
            (identical(other.prodiId, prodiId) || other.prodiId == prodiId) &&
            (identical(other.kodeKurikulum, kodeKurikulum) ||
                other.kodeKurikulum == kodeKurikulum) &&
            (identical(other.namaKurikulum, namaKurikulum) ||
                other.namaKurikulum == namaKurikulum) &&
            (identical(other.tahunMulai, tahunMulai) ||
                other.tahunMulai == tahunMulai) &&
            (identical(other.statusKurikulum, statusKurikulum) ||
                other.statusKurikulum == statusKurikulum));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, prodiId, kodeKurikulum,
      namaKurikulum, tahunMulai, statusKurikulum);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KurikulumRequestImplCopyWith<_$KurikulumRequestImpl> get copyWith =>
      __$$KurikulumRequestImplCopyWithImpl<_$KurikulumRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KurikulumRequestImplToJson(
      this,
    );
  }
}

abstract class _KurikulumRequest implements KurikulumRequest {
  const factory _KurikulumRequest(
      {@JsonKey(name: 'prodi_id') required final int prodiId,
      @JsonKey(name: 'kode_kurikulum') required final String kodeKurikulum,
      @JsonKey(name: 'nama_kurikulum') required final String namaKurikulum,
      @JsonKey(name: 'tahun_mulai') required final int tahunMulai,
      @JsonKey(name: 'status_kurikulum')
      required final bool statusKurikulum}) = _$KurikulumRequestImpl;

  factory _KurikulumRequest.fromJson(Map<String, dynamic> json) =
      _$KurikulumRequestImpl.fromJson;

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
  @JsonKey(ignore: true)
  _$$KurikulumRequestImplCopyWith<_$KurikulumRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
