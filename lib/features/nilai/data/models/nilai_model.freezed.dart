// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nilai_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NilaiModel _$NilaiModelFromJson(Map<String, dynamic> json) {
  return _NilaiModel.fromJson(json);
}

/// @nodoc
mixin _$NilaiModel {
  @JsonKey(name: 'nilai_id')
  int get nilaiId => throw _privateConstructorUsedError;
  @JsonKey(name: 'krs_id')
  int get krsId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_mk')
  String get kodeMk => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_mk')
  String get namaMk => throw _privateConstructorUsedError;
  int get sks => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_angka')
  double? get nilaiAngka => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_huruf')
  String? get nilaiHuruf => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_bobot')
  double? get nilaiBobot => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_akhir')
  double? get nilaiAkhir => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_indeks')
  double? get nilaiIndeks => throw _privateConstructorUsedError;
  String? get keterangan => throw _privateConstructorUsedError;
  @JsonKey(name: 'tahun_akademik')
  Map<String, dynamic>? get tahunAkademik => throw _privateConstructorUsedError;
  @JsonKey(name: 'semester')
  String? get semester => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NilaiModelCopyWith<NilaiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NilaiModelCopyWith<$Res> {
  factory $NilaiModelCopyWith(
          NilaiModel value, $Res Function(NilaiModel) then) =
      _$NilaiModelCopyWithImpl<$Res, NilaiModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'nilai_id') int nilaiId,
      @JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'kode_mk') String kodeMk,
      @JsonKey(name: 'nama_mk') String namaMk,
      int sks,
      @JsonKey(name: 'nilai_angka') double? nilaiAngka,
      @JsonKey(name: 'nilai_huruf') String? nilaiHuruf,
      @JsonKey(name: 'nilai_bobot') double? nilaiBobot,
      @JsonKey(name: 'nilai_akhir') double? nilaiAkhir,
      @JsonKey(name: 'nilai_indeks') double? nilaiIndeks,
      String? keterangan,
      @JsonKey(name: 'tahun_akademik') Map<String, dynamic>? tahunAkademik,
      @JsonKey(name: 'semester') String? semester});
}

/// @nodoc
class _$NilaiModelCopyWithImpl<$Res, $Val extends NilaiModel>
    implements $NilaiModelCopyWith<$Res> {
  _$NilaiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nilaiId = null,
    Object? krsId = null,
    Object? kodeMk = null,
    Object? namaMk = null,
    Object? sks = null,
    Object? nilaiAngka = freezed,
    Object? nilaiHuruf = freezed,
    Object? nilaiBobot = freezed,
    Object? nilaiAkhir = freezed,
    Object? nilaiIndeks = freezed,
    Object? keterangan = freezed,
    Object? tahunAkademik = freezed,
    Object? semester = freezed,
  }) {
    return _then(_value.copyWith(
      nilaiId: null == nilaiId
          ? _value.nilaiId
          : nilaiId // ignore: cast_nullable_to_non_nullable
              as int,
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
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
      nilaiAngka: freezed == nilaiAngka
          ? _value.nilaiAngka
          : nilaiAngka // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiHuruf: freezed == nilaiHuruf
          ? _value.nilaiHuruf
          : nilaiHuruf // ignore: cast_nullable_to_non_nullable
              as String?,
      nilaiBobot: freezed == nilaiBobot
          ? _value.nilaiBobot
          : nilaiBobot // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiAkhir: freezed == nilaiAkhir
          ? _value.nilaiAkhir
          : nilaiAkhir // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiIndeks: freezed == nilaiIndeks
          ? _value.nilaiIndeks
          : nilaiIndeks // ignore: cast_nullable_to_non_nullable
              as double?,
      keterangan: freezed == keterangan
          ? _value.keterangan
          : keterangan // ignore: cast_nullable_to_non_nullable
              as String?,
      tahunAkademik: freezed == tahunAkademik
          ? _value.tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      semester: freezed == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NilaiModelImplCopyWith<$Res>
    implements $NilaiModelCopyWith<$Res> {
  factory _$$NilaiModelImplCopyWith(
          _$NilaiModelImpl value, $Res Function(_$NilaiModelImpl) then) =
      __$$NilaiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'nilai_id') int nilaiId,
      @JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'kode_mk') String kodeMk,
      @JsonKey(name: 'nama_mk') String namaMk,
      int sks,
      @JsonKey(name: 'nilai_angka') double? nilaiAngka,
      @JsonKey(name: 'nilai_huruf') String? nilaiHuruf,
      @JsonKey(name: 'nilai_bobot') double? nilaiBobot,
      @JsonKey(name: 'nilai_akhir') double? nilaiAkhir,
      @JsonKey(name: 'nilai_indeks') double? nilaiIndeks,
      String? keterangan,
      @JsonKey(name: 'tahun_akademik') Map<String, dynamic>? tahunAkademik,
      @JsonKey(name: 'semester') String? semester});
}

/// @nodoc
class __$$NilaiModelImplCopyWithImpl<$Res>
    extends _$NilaiModelCopyWithImpl<$Res, _$NilaiModelImpl>
    implements _$$NilaiModelImplCopyWith<$Res> {
  __$$NilaiModelImplCopyWithImpl(
      _$NilaiModelImpl _value, $Res Function(_$NilaiModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nilaiId = null,
    Object? krsId = null,
    Object? kodeMk = null,
    Object? namaMk = null,
    Object? sks = null,
    Object? nilaiAngka = freezed,
    Object? nilaiHuruf = freezed,
    Object? nilaiBobot = freezed,
    Object? nilaiAkhir = freezed,
    Object? nilaiIndeks = freezed,
    Object? keterangan = freezed,
    Object? tahunAkademik = freezed,
    Object? semester = freezed,
  }) {
    return _then(_$NilaiModelImpl(
      nilaiId: null == nilaiId
          ? _value.nilaiId
          : nilaiId // ignore: cast_nullable_to_non_nullable
              as int,
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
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
      nilaiAngka: freezed == nilaiAngka
          ? _value.nilaiAngka
          : nilaiAngka // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiHuruf: freezed == nilaiHuruf
          ? _value.nilaiHuruf
          : nilaiHuruf // ignore: cast_nullable_to_non_nullable
              as String?,
      nilaiBobot: freezed == nilaiBobot
          ? _value.nilaiBobot
          : nilaiBobot // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiAkhir: freezed == nilaiAkhir
          ? _value.nilaiAkhir
          : nilaiAkhir // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiIndeks: freezed == nilaiIndeks
          ? _value.nilaiIndeks
          : nilaiIndeks // ignore: cast_nullable_to_non_nullable
              as double?,
      keterangan: freezed == keterangan
          ? _value.keterangan
          : keterangan // ignore: cast_nullable_to_non_nullable
              as String?,
      tahunAkademik: freezed == tahunAkademik
          ? _value._tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      semester: freezed == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NilaiModelImpl extends _NilaiModel {
  const _$NilaiModelImpl(
      {@JsonKey(name: 'nilai_id') this.nilaiId = 0,
      @JsonKey(name: 'krs_id') required this.krsId,
      @JsonKey(name: 'kode_mk') required this.kodeMk,
      @JsonKey(name: 'nama_mk') required this.namaMk,
      required this.sks,
      @JsonKey(name: 'nilai_angka') this.nilaiAngka,
      @JsonKey(name: 'nilai_huruf') this.nilaiHuruf,
      @JsonKey(name: 'nilai_bobot') this.nilaiBobot,
      @JsonKey(name: 'nilai_akhir') this.nilaiAkhir,
      @JsonKey(name: 'nilai_indeks') this.nilaiIndeks,
      this.keterangan,
      @JsonKey(name: 'tahun_akademik')
      final Map<String, dynamic>? tahunAkademik,
      @JsonKey(name: 'semester') this.semester})
      : _tahunAkademik = tahunAkademik,
        super._();

  factory _$NilaiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NilaiModelImplFromJson(json);

  @override
  @JsonKey(name: 'nilai_id')
  final int nilaiId;
  @override
  @JsonKey(name: 'krs_id')
  final int krsId;
  @override
  @JsonKey(name: 'kode_mk')
  final String kodeMk;
  @override
  @JsonKey(name: 'nama_mk')
  final String namaMk;
  @override
  final int sks;
  @override
  @JsonKey(name: 'nilai_angka')
  final double? nilaiAngka;
  @override
  @JsonKey(name: 'nilai_huruf')
  final String? nilaiHuruf;
  @override
  @JsonKey(name: 'nilai_bobot')
  final double? nilaiBobot;
  @override
  @JsonKey(name: 'nilai_akhir')
  final double? nilaiAkhir;
  @override
  @JsonKey(name: 'nilai_indeks')
  final double? nilaiIndeks;
  @override
  final String? keterangan;
  final Map<String, dynamic>? _tahunAkademik;
  @override
  @JsonKey(name: 'tahun_akademik')
  Map<String, dynamic>? get tahunAkademik {
    final value = _tahunAkademik;
    if (value == null) return null;
    if (_tahunAkademik is EqualUnmodifiableMapView) return _tahunAkademik;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(name: 'semester')
  final String? semester;

  @override
  String toString() {
    return 'NilaiModel(nilaiId: $nilaiId, krsId: $krsId, kodeMk: $kodeMk, namaMk: $namaMk, sks: $sks, nilaiAngka: $nilaiAngka, nilaiHuruf: $nilaiHuruf, nilaiBobot: $nilaiBobot, nilaiAkhir: $nilaiAkhir, nilaiIndeks: $nilaiIndeks, keterangan: $keterangan, tahunAkademik: $tahunAkademik, semester: $semester)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NilaiModelImpl &&
            (identical(other.nilaiId, nilaiId) || other.nilaiId == nilaiId) &&
            (identical(other.krsId, krsId) || other.krsId == krsId) &&
            (identical(other.kodeMk, kodeMk) || other.kodeMk == kodeMk) &&
            (identical(other.namaMk, namaMk) || other.namaMk == namaMk) &&
            (identical(other.sks, sks) || other.sks == sks) &&
            (identical(other.nilaiAngka, nilaiAngka) ||
                other.nilaiAngka == nilaiAngka) &&
            (identical(other.nilaiHuruf, nilaiHuruf) ||
                other.nilaiHuruf == nilaiHuruf) &&
            (identical(other.nilaiBobot, nilaiBobot) ||
                other.nilaiBobot == nilaiBobot) &&
            (identical(other.nilaiAkhir, nilaiAkhir) ||
                other.nilaiAkhir == nilaiAkhir) &&
            (identical(other.nilaiIndeks, nilaiIndeks) ||
                other.nilaiIndeks == nilaiIndeks) &&
            (identical(other.keterangan, keterangan) ||
                other.keterangan == keterangan) &&
            const DeepCollectionEquality()
                .equals(other._tahunAkademik, _tahunAkademik) &&
            (identical(other.semester, semester) ||
                other.semester == semester));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      nilaiId,
      krsId,
      kodeMk,
      namaMk,
      sks,
      nilaiAngka,
      nilaiHuruf,
      nilaiBobot,
      nilaiAkhir,
      nilaiIndeks,
      keterangan,
      const DeepCollectionEquality().hash(_tahunAkademik),
      semester);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NilaiModelImplCopyWith<_$NilaiModelImpl> get copyWith =>
      __$$NilaiModelImplCopyWithImpl<_$NilaiModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NilaiModelImplToJson(
      this,
    );
  }
}

abstract class _NilaiModel extends NilaiModel {
  const factory _NilaiModel(
      {@JsonKey(name: 'nilai_id') final int nilaiId,
      @JsonKey(name: 'krs_id') required final int krsId,
      @JsonKey(name: 'kode_mk') required final String kodeMk,
      @JsonKey(name: 'nama_mk') required final String namaMk,
      required final int sks,
      @JsonKey(name: 'nilai_angka') final double? nilaiAngka,
      @JsonKey(name: 'nilai_huruf') final String? nilaiHuruf,
      @JsonKey(name: 'nilai_bobot') final double? nilaiBobot,
      @JsonKey(name: 'nilai_akhir') final double? nilaiAkhir,
      @JsonKey(name: 'nilai_indeks') final double? nilaiIndeks,
      final String? keterangan,
      @JsonKey(name: 'tahun_akademik')
      final Map<String, dynamic>? tahunAkademik,
      @JsonKey(name: 'semester') final String? semester}) = _$NilaiModelImpl;
  const _NilaiModel._() : super._();

  factory _NilaiModel.fromJson(Map<String, dynamic> json) =
      _$NilaiModelImpl.fromJson;

  @override
  @JsonKey(name: 'nilai_id')
  int get nilaiId;
  @override
  @JsonKey(name: 'krs_id')
  int get krsId;
  @override
  @JsonKey(name: 'kode_mk')
  String get kodeMk;
  @override
  @JsonKey(name: 'nama_mk')
  String get namaMk;
  @override
  int get sks;
  @override
  @JsonKey(name: 'nilai_angka')
  double? get nilaiAngka;
  @override
  @JsonKey(name: 'nilai_huruf')
  String? get nilaiHuruf;
  @override
  @JsonKey(name: 'nilai_bobot')
  double? get nilaiBobot;
  @override
  @JsonKey(name: 'nilai_akhir')
  double? get nilaiAkhir;
  @override
  @JsonKey(name: 'nilai_indeks')
  double? get nilaiIndeks;
  @override
  String? get keterangan;
  @override
  @JsonKey(name: 'tahun_akademik')
  Map<String, dynamic>? get tahunAkademik;
  @override
  @JsonKey(name: 'semester')
  String? get semester;
  @override
  @JsonKey(ignore: true)
  _$$NilaiModelImplCopyWith<_$NilaiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

KHSModel _$KHSModelFromJson(Map<String, dynamic> json) {
  return _KHSModel.fromJson(json);
}

/// @nodoc
mixin _$KHSModel {
  @JsonKey(name: 'tahun_akademik')
  String get tahunAkademik => throw _privateConstructorUsedError;
  String get semester => throw _privateConstructorUsedError;
  @JsonKey(name: 'ip_semester')
  double get ipSemester => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_sks')
  int get totalSks => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_list')
  List<NilaiModel> get nilaiList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KHSModelCopyWith<KHSModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KHSModelCopyWith<$Res> {
  factory $KHSModelCopyWith(KHSModel value, $Res Function(KHSModel) then) =
      _$KHSModelCopyWithImpl<$Res, KHSModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'tahun_akademik') String tahunAkademik,
      String semester,
      @JsonKey(name: 'ip_semester') double ipSemester,
      @JsonKey(name: 'total_sks') int totalSks,
      @JsonKey(name: 'nilai_list') List<NilaiModel> nilaiList});
}

/// @nodoc
class _$KHSModelCopyWithImpl<$Res, $Val extends KHSModel>
    implements $KHSModelCopyWith<$Res> {
  _$KHSModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tahunAkademik = null,
    Object? semester = null,
    Object? ipSemester = null,
    Object? totalSks = null,
    Object? nilaiList = null,
  }) {
    return _then(_value.copyWith(
      tahunAkademik: null == tahunAkademik
          ? _value.tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as String,
      semester: null == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String,
      ipSemester: null == ipSemester
          ? _value.ipSemester
          : ipSemester // ignore: cast_nullable_to_non_nullable
              as double,
      totalSks: null == totalSks
          ? _value.totalSks
          : totalSks // ignore: cast_nullable_to_non_nullable
              as int,
      nilaiList: null == nilaiList
          ? _value.nilaiList
          : nilaiList // ignore: cast_nullable_to_non_nullable
              as List<NilaiModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KHSModelImplCopyWith<$Res>
    implements $KHSModelCopyWith<$Res> {
  factory _$$KHSModelImplCopyWith(
          _$KHSModelImpl value, $Res Function(_$KHSModelImpl) then) =
      __$$KHSModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'tahun_akademik') String tahunAkademik,
      String semester,
      @JsonKey(name: 'ip_semester') double ipSemester,
      @JsonKey(name: 'total_sks') int totalSks,
      @JsonKey(name: 'nilai_list') List<NilaiModel> nilaiList});
}

/// @nodoc
class __$$KHSModelImplCopyWithImpl<$Res>
    extends _$KHSModelCopyWithImpl<$Res, _$KHSModelImpl>
    implements _$$KHSModelImplCopyWith<$Res> {
  __$$KHSModelImplCopyWithImpl(
      _$KHSModelImpl _value, $Res Function(_$KHSModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tahunAkademik = null,
    Object? semester = null,
    Object? ipSemester = null,
    Object? totalSks = null,
    Object? nilaiList = null,
  }) {
    return _then(_$KHSModelImpl(
      tahunAkademik: null == tahunAkademik
          ? _value.tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as String,
      semester: null == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String,
      ipSemester: null == ipSemester
          ? _value.ipSemester
          : ipSemester // ignore: cast_nullable_to_non_nullable
              as double,
      totalSks: null == totalSks
          ? _value.totalSks
          : totalSks // ignore: cast_nullable_to_non_nullable
              as int,
      nilaiList: null == nilaiList
          ? _value._nilaiList
          : nilaiList // ignore: cast_nullable_to_non_nullable
              as List<NilaiModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KHSModelImpl extends _KHSModel {
  const _$KHSModelImpl(
      {@JsonKey(name: 'tahun_akademik') required this.tahunAkademik,
      required this.semester,
      @JsonKey(name: 'ip_semester') required this.ipSemester,
      @JsonKey(name: 'total_sks') required this.totalSks,
      @JsonKey(name: 'nilai_list') required final List<NilaiModel> nilaiList})
      : _nilaiList = nilaiList,
        super._();

  factory _$KHSModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$KHSModelImplFromJson(json);

  @override
  @JsonKey(name: 'tahun_akademik')
  final String tahunAkademik;
  @override
  final String semester;
  @override
  @JsonKey(name: 'ip_semester')
  final double ipSemester;
  @override
  @JsonKey(name: 'total_sks')
  final int totalSks;
  final List<NilaiModel> _nilaiList;
  @override
  @JsonKey(name: 'nilai_list')
  List<NilaiModel> get nilaiList {
    if (_nilaiList is EqualUnmodifiableListView) return _nilaiList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_nilaiList);
  }

  @override
  String toString() {
    return 'KHSModel(tahunAkademik: $tahunAkademik, semester: $semester, ipSemester: $ipSemester, totalSks: $totalSks, nilaiList: $nilaiList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KHSModelImpl &&
            (identical(other.tahunAkademik, tahunAkademik) ||
                other.tahunAkademik == tahunAkademik) &&
            (identical(other.semester, semester) ||
                other.semester == semester) &&
            (identical(other.ipSemester, ipSemester) ||
                other.ipSemester == ipSemester) &&
            (identical(other.totalSks, totalSks) ||
                other.totalSks == totalSks) &&
            const DeepCollectionEquality()
                .equals(other._nilaiList, _nilaiList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, tahunAkademik, semester,
      ipSemester, totalSks, const DeepCollectionEquality().hash(_nilaiList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KHSModelImplCopyWith<_$KHSModelImpl> get copyWith =>
      __$$KHSModelImplCopyWithImpl<_$KHSModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KHSModelImplToJson(
      this,
    );
  }
}

abstract class _KHSModel extends KHSModel {
  const factory _KHSModel(
      {@JsonKey(name: 'tahun_akademik') required final String tahunAkademik,
      required final String semester,
      @JsonKey(name: 'ip_semester') required final double ipSemester,
      @JsonKey(name: 'total_sks') required final int totalSks,
      @JsonKey(name: 'nilai_list')
      required final List<NilaiModel> nilaiList}) = _$KHSModelImpl;
  const _KHSModel._() : super._();

  factory _KHSModel.fromJson(Map<String, dynamic> json) =
      _$KHSModelImpl.fromJson;

  @override
  @JsonKey(name: 'tahun_akademik')
  String get tahunAkademik;
  @override
  String get semester;
  @override
  @JsonKey(name: 'ip_semester')
  double get ipSemester;
  @override
  @JsonKey(name: 'total_sks')
  int get totalSks;
  @override
  @JsonKey(name: 'nilai_list')
  List<NilaiModel> get nilaiList;
  @override
  @JsonKey(ignore: true)
  _$$KHSModelImplCopyWith<_$KHSModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SemesterDataModel _$SemesterDataModelFromJson(Map<String, dynamic> json) {
  return _SemesterDataModel.fromJson(json);
}

/// @nodoc
mixin _$SemesterDataModel {
  @JsonKey(name: 'tahun')
  String get tahunAkademik => throw _privateConstructorUsedError;
  String get semester => throw _privateConstructorUsedError;
  @JsonKey(name: 'ips')
  double get ipSemester => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_sks')
  int get sks => throw _privateConstructorUsedError;
  @JsonKey(name: 'daftar_nilai')
  List<NilaiModel> get nilaiList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SemesterDataModelCopyWith<SemesterDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SemesterDataModelCopyWith<$Res> {
  factory $SemesterDataModelCopyWith(
          SemesterDataModel value, $Res Function(SemesterDataModel) then) =
      _$SemesterDataModelCopyWithImpl<$Res, SemesterDataModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'tahun') String tahunAkademik,
      String semester,
      @JsonKey(name: 'ips') double ipSemester,
      @JsonKey(name: 'total_sks') int sks,
      @JsonKey(name: 'daftar_nilai') List<NilaiModel> nilaiList});
}

/// @nodoc
class _$SemesterDataModelCopyWithImpl<$Res, $Val extends SemesterDataModel>
    implements $SemesterDataModelCopyWith<$Res> {
  _$SemesterDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tahunAkademik = null,
    Object? semester = null,
    Object? ipSemester = null,
    Object? sks = null,
    Object? nilaiList = null,
  }) {
    return _then(_value.copyWith(
      tahunAkademik: null == tahunAkademik
          ? _value.tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as String,
      semester: null == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String,
      ipSemester: null == ipSemester
          ? _value.ipSemester
          : ipSemester // ignore: cast_nullable_to_non_nullable
              as double,
      sks: null == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int,
      nilaiList: null == nilaiList
          ? _value.nilaiList
          : nilaiList // ignore: cast_nullable_to_non_nullable
              as List<NilaiModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SemesterDataModelImplCopyWith<$Res>
    implements $SemesterDataModelCopyWith<$Res> {
  factory _$$SemesterDataModelImplCopyWith(_$SemesterDataModelImpl value,
          $Res Function(_$SemesterDataModelImpl) then) =
      __$$SemesterDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'tahun') String tahunAkademik,
      String semester,
      @JsonKey(name: 'ips') double ipSemester,
      @JsonKey(name: 'total_sks') int sks,
      @JsonKey(name: 'daftar_nilai') List<NilaiModel> nilaiList});
}

/// @nodoc
class __$$SemesterDataModelImplCopyWithImpl<$Res>
    extends _$SemesterDataModelCopyWithImpl<$Res, _$SemesterDataModelImpl>
    implements _$$SemesterDataModelImplCopyWith<$Res> {
  __$$SemesterDataModelImplCopyWithImpl(_$SemesterDataModelImpl _value,
      $Res Function(_$SemesterDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tahunAkademik = null,
    Object? semester = null,
    Object? ipSemester = null,
    Object? sks = null,
    Object? nilaiList = null,
  }) {
    return _then(_$SemesterDataModelImpl(
      tahunAkademik: null == tahunAkademik
          ? _value.tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as String,
      semester: null == semester
          ? _value.semester
          : semester // ignore: cast_nullable_to_non_nullable
              as String,
      ipSemester: null == ipSemester
          ? _value.ipSemester
          : ipSemester // ignore: cast_nullable_to_non_nullable
              as double,
      sks: null == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int,
      nilaiList: null == nilaiList
          ? _value._nilaiList
          : nilaiList // ignore: cast_nullable_to_non_nullable
              as List<NilaiModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SemesterDataModelImpl extends _SemesterDataModel {
  const _$SemesterDataModelImpl(
      {@JsonKey(name: 'tahun') required this.tahunAkademik,
      required this.semester,
      @JsonKey(name: 'ips') required this.ipSemester,
      @JsonKey(name: 'total_sks') required this.sks,
      @JsonKey(name: 'daftar_nilai') required final List<NilaiModel> nilaiList})
      : _nilaiList = nilaiList,
        super._();

  factory _$SemesterDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SemesterDataModelImplFromJson(json);

  @override
  @JsonKey(name: 'tahun')
  final String tahunAkademik;
  @override
  final String semester;
  @override
  @JsonKey(name: 'ips')
  final double ipSemester;
  @override
  @JsonKey(name: 'total_sks')
  final int sks;
  final List<NilaiModel> _nilaiList;
  @override
  @JsonKey(name: 'daftar_nilai')
  List<NilaiModel> get nilaiList {
    if (_nilaiList is EqualUnmodifiableListView) return _nilaiList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_nilaiList);
  }

  @override
  String toString() {
    return 'SemesterDataModel(tahunAkademik: $tahunAkademik, semester: $semester, ipSemester: $ipSemester, sks: $sks, nilaiList: $nilaiList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SemesterDataModelImpl &&
            (identical(other.tahunAkademik, tahunAkademik) ||
                other.tahunAkademik == tahunAkademik) &&
            (identical(other.semester, semester) ||
                other.semester == semester) &&
            (identical(other.ipSemester, ipSemester) ||
                other.ipSemester == ipSemester) &&
            (identical(other.sks, sks) || other.sks == sks) &&
            const DeepCollectionEquality()
                .equals(other._nilaiList, _nilaiList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, tahunAkademik, semester,
      ipSemester, sks, const DeepCollectionEquality().hash(_nilaiList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SemesterDataModelImplCopyWith<_$SemesterDataModelImpl> get copyWith =>
      __$$SemesterDataModelImplCopyWithImpl<_$SemesterDataModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SemesterDataModelImplToJson(
      this,
    );
  }
}

abstract class _SemesterDataModel extends SemesterDataModel {
  const factory _SemesterDataModel(
      {@JsonKey(name: 'tahun') required final String tahunAkademik,
      required final String semester,
      @JsonKey(name: 'ips') required final double ipSemester,
      @JsonKey(name: 'total_sks') required final int sks,
      @JsonKey(name: 'daftar_nilai')
      required final List<NilaiModel> nilaiList}) = _$SemesterDataModelImpl;
  const _SemesterDataModel._() : super._();

  factory _SemesterDataModel.fromJson(Map<String, dynamic> json) =
      _$SemesterDataModelImpl.fromJson;

  @override
  @JsonKey(name: 'tahun')
  String get tahunAkademik;
  @override
  String get semester;
  @override
  @JsonKey(name: 'ips')
  double get ipSemester;
  @override
  @JsonKey(name: 'total_sks')
  int get sks;
  @override
  @JsonKey(name: 'daftar_nilai')
  List<NilaiModel> get nilaiList;
  @override
  @JsonKey(ignore: true)
  _$$SemesterDataModelImplCopyWith<_$SemesterDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TranskripModel _$TranskripModelFromJson(Map<String, dynamic> json) {
  return _TranskripModel.fromJson(json);
}

/// @nodoc
mixin _$TranskripModel {
  @JsonKey(name: 'ipk_kumulatif')
  double get ipk => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_sks_lulus')
  int get totalSksLulus => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_per_semester')
  List<SemesterDataModel> get semesterList =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TranskripModelCopyWith<TranskripModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TranskripModelCopyWith<$Res> {
  factory $TranskripModelCopyWith(
          TranskripModel value, $Res Function(TranskripModel) then) =
      _$TranskripModelCopyWithImpl<$Res, TranskripModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ipk_kumulatif') double ipk,
      @JsonKey(name: 'total_sks_lulus') int totalSksLulus,
      @JsonKey(name: 'nilai_per_semester')
      List<SemesterDataModel> semesterList});
}

/// @nodoc
class _$TranskripModelCopyWithImpl<$Res, $Val extends TranskripModel>
    implements $TranskripModelCopyWith<$Res> {
  _$TranskripModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ipk = null,
    Object? totalSksLulus = null,
    Object? semesterList = null,
  }) {
    return _then(_value.copyWith(
      ipk: null == ipk
          ? _value.ipk
          : ipk // ignore: cast_nullable_to_non_nullable
              as double,
      totalSksLulus: null == totalSksLulus
          ? _value.totalSksLulus
          : totalSksLulus // ignore: cast_nullable_to_non_nullable
              as int,
      semesterList: null == semesterList
          ? _value.semesterList
          : semesterList // ignore: cast_nullable_to_non_nullable
              as List<SemesterDataModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TranskripModelImplCopyWith<$Res>
    implements $TranskripModelCopyWith<$Res> {
  factory _$$TranskripModelImplCopyWith(_$TranskripModelImpl value,
          $Res Function(_$TranskripModelImpl) then) =
      __$$TranskripModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ipk_kumulatif') double ipk,
      @JsonKey(name: 'total_sks_lulus') int totalSksLulus,
      @JsonKey(name: 'nilai_per_semester')
      List<SemesterDataModel> semesterList});
}

/// @nodoc
class __$$TranskripModelImplCopyWithImpl<$Res>
    extends _$TranskripModelCopyWithImpl<$Res, _$TranskripModelImpl>
    implements _$$TranskripModelImplCopyWith<$Res> {
  __$$TranskripModelImplCopyWithImpl(
      _$TranskripModelImpl _value, $Res Function(_$TranskripModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ipk = null,
    Object? totalSksLulus = null,
    Object? semesterList = null,
  }) {
    return _then(_$TranskripModelImpl(
      ipk: null == ipk
          ? _value.ipk
          : ipk // ignore: cast_nullable_to_non_nullable
              as double,
      totalSksLulus: null == totalSksLulus
          ? _value.totalSksLulus
          : totalSksLulus // ignore: cast_nullable_to_non_nullable
              as int,
      semesterList: null == semesterList
          ? _value._semesterList
          : semesterList // ignore: cast_nullable_to_non_nullable
              as List<SemesterDataModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TranskripModelImpl extends _TranskripModel {
  const _$TranskripModelImpl(
      {@JsonKey(name: 'ipk_kumulatif') required this.ipk,
      @JsonKey(name: 'total_sks_lulus') required this.totalSksLulus,
      @JsonKey(name: 'nilai_per_semester')
      required final List<SemesterDataModel> semesterList})
      : _semesterList = semesterList,
        super._();

  factory _$TranskripModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TranskripModelImplFromJson(json);

  @override
  @JsonKey(name: 'ipk_kumulatif')
  final double ipk;
  @override
  @JsonKey(name: 'total_sks_lulus')
  final int totalSksLulus;
  final List<SemesterDataModel> _semesterList;
  @override
  @JsonKey(name: 'nilai_per_semester')
  List<SemesterDataModel> get semesterList {
    if (_semesterList is EqualUnmodifiableListView) return _semesterList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_semesterList);
  }

  @override
  String toString() {
    return 'TranskripModel(ipk: $ipk, totalSksLulus: $totalSksLulus, semesterList: $semesterList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranskripModelImpl &&
            (identical(other.ipk, ipk) || other.ipk == ipk) &&
            (identical(other.totalSksLulus, totalSksLulus) ||
                other.totalSksLulus == totalSksLulus) &&
            const DeepCollectionEquality()
                .equals(other._semesterList, _semesterList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, ipk, totalSksLulus,
      const DeepCollectionEquality().hash(_semesterList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TranskripModelImplCopyWith<_$TranskripModelImpl> get copyWith =>
      __$$TranskripModelImplCopyWithImpl<_$TranskripModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TranskripModelImplToJson(
      this,
    );
  }
}

abstract class _TranskripModel extends TranskripModel {
  const factory _TranskripModel(
          {@JsonKey(name: 'ipk_kumulatif') required final double ipk,
          @JsonKey(name: 'total_sks_lulus') required final int totalSksLulus,
          @JsonKey(name: 'nilai_per_semester')
          required final List<SemesterDataModel> semesterList}) =
      _$TranskripModelImpl;
  const _TranskripModel._() : super._();

  factory _TranskripModel.fromJson(Map<String, dynamic> json) =
      _$TranskripModelImpl.fromJson;

  @override
  @JsonKey(name: 'ipk_kumulatif')
  double get ipk;
  @override
  @JsonKey(name: 'total_sks_lulus')
  int get totalSksLulus;
  @override
  @JsonKey(name: 'nilai_per_semester')
  List<SemesterDataModel> get semesterList;
  @override
  @JsonKey(ignore: true)
  _$$TranskripModelImplCopyWith<_$TranskripModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NilaiResponse _$NilaiResponseFromJson(Map<String, dynamic> json) {
  return _NilaiResponse.fromJson(json);
}

/// @nodoc
mixin _$NilaiResponse {
  List<NilaiModel>? get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NilaiResponseCopyWith<NilaiResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NilaiResponseCopyWith<$Res> {
  factory $NilaiResponseCopyWith(
          NilaiResponse value, $Res Function(NilaiResponse) then) =
      _$NilaiResponseCopyWithImpl<$Res, NilaiResponse>;
  @useResult
  $Res call({List<NilaiModel>? data, String message});
}

/// @nodoc
class _$NilaiResponseCopyWithImpl<$Res, $Val extends NilaiResponse>
    implements $NilaiResponseCopyWith<$Res> {
  _$NilaiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<NilaiModel>?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NilaiResponseImplCopyWith<$Res>
    implements $NilaiResponseCopyWith<$Res> {
  factory _$$NilaiResponseImplCopyWith(
          _$NilaiResponseImpl value, $Res Function(_$NilaiResponseImpl) then) =
      __$$NilaiResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<NilaiModel>? data, String message});
}

/// @nodoc
class __$$NilaiResponseImplCopyWithImpl<$Res>
    extends _$NilaiResponseCopyWithImpl<$Res, _$NilaiResponseImpl>
    implements _$$NilaiResponseImplCopyWith<$Res> {
  __$$NilaiResponseImplCopyWithImpl(
      _$NilaiResponseImpl _value, $Res Function(_$NilaiResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? message = null,
  }) {
    return _then(_$NilaiResponseImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<NilaiModel>?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NilaiResponseImpl implements _NilaiResponse {
  const _$NilaiResponseImpl(
      {final List<NilaiModel>? data, required this.message})
      : _data = data;

  factory _$NilaiResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NilaiResponseImplFromJson(json);

  final List<NilaiModel>? _data;
  @override
  List<NilaiModel>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String message;

  @override
  String toString() {
    return 'NilaiResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NilaiResponseImpl &&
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
  _$$NilaiResponseImplCopyWith<_$NilaiResponseImpl> get copyWith =>
      __$$NilaiResponseImplCopyWithImpl<_$NilaiResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NilaiResponseImplToJson(
      this,
    );
  }
}

abstract class _NilaiResponse implements NilaiResponse {
  const factory _NilaiResponse(
      {final List<NilaiModel>? data,
      required final String message}) = _$NilaiResponseImpl;

  factory _NilaiResponse.fromJson(Map<String, dynamic> json) =
      _$NilaiResponseImpl.fromJson;

  @override
  List<NilaiModel>? get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$NilaiResponseImplCopyWith<_$NilaiResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

KHSResponse _$KHSResponseFromJson(Map<String, dynamic> json) {
  return _KHSResponse.fromJson(json);
}

/// @nodoc
mixin _$KHSResponse {
  KHSModel get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KHSResponseCopyWith<KHSResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KHSResponseCopyWith<$Res> {
  factory $KHSResponseCopyWith(
          KHSResponse value, $Res Function(KHSResponse) then) =
      _$KHSResponseCopyWithImpl<$Res, KHSResponse>;
  @useResult
  $Res call({KHSModel data, String message});

  $KHSModelCopyWith<$Res> get data;
}

/// @nodoc
class _$KHSResponseCopyWithImpl<$Res, $Val extends KHSResponse>
    implements $KHSResponseCopyWith<$Res> {
  _$KHSResponseCopyWithImpl(this._value, this._then);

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
              as KHSModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $KHSModelCopyWith<$Res> get data {
    return $KHSModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$KHSResponseImplCopyWith<$Res>
    implements $KHSResponseCopyWith<$Res> {
  factory _$$KHSResponseImplCopyWith(
          _$KHSResponseImpl value, $Res Function(_$KHSResponseImpl) then) =
      __$$KHSResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({KHSModel data, String message});

  @override
  $KHSModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$KHSResponseImplCopyWithImpl<$Res>
    extends _$KHSResponseCopyWithImpl<$Res, _$KHSResponseImpl>
    implements _$$KHSResponseImplCopyWith<$Res> {
  __$$KHSResponseImplCopyWithImpl(
      _$KHSResponseImpl _value, $Res Function(_$KHSResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$KHSResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as KHSModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KHSResponseImpl implements _KHSResponse {
  const _$KHSResponseImpl({required this.data, required this.message});

  factory _$KHSResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$KHSResponseImplFromJson(json);

  @override
  final KHSModel data;
  @override
  final String message;

  @override
  String toString() {
    return 'KHSResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KHSResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KHSResponseImplCopyWith<_$KHSResponseImpl> get copyWith =>
      __$$KHSResponseImplCopyWithImpl<_$KHSResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KHSResponseImplToJson(
      this,
    );
  }
}

abstract class _KHSResponse implements KHSResponse {
  const factory _KHSResponse(
      {required final KHSModel data,
      required final String message}) = _$KHSResponseImpl;

  factory _KHSResponse.fromJson(Map<String, dynamic> json) =
      _$KHSResponseImpl.fromJson;

  @override
  KHSModel get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$KHSResponseImplCopyWith<_$KHSResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TranskripResponse _$TranskripResponseFromJson(Map<String, dynamic> json) {
  return _TranskripResponse.fromJson(json);
}

/// @nodoc
mixin _$TranskripResponse {
  TranskripModel get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TranskripResponseCopyWith<TranskripResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TranskripResponseCopyWith<$Res> {
  factory $TranskripResponseCopyWith(
          TranskripResponse value, $Res Function(TranskripResponse) then) =
      _$TranskripResponseCopyWithImpl<$Res, TranskripResponse>;
  @useResult
  $Res call({TranskripModel data, String message});

  $TranskripModelCopyWith<$Res> get data;
}

/// @nodoc
class _$TranskripResponseCopyWithImpl<$Res, $Val extends TranskripResponse>
    implements $TranskripResponseCopyWith<$Res> {
  _$TranskripResponseCopyWithImpl(this._value, this._then);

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
              as TranskripModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TranskripModelCopyWith<$Res> get data {
    return $TranskripModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TranskripResponseImplCopyWith<$Res>
    implements $TranskripResponseCopyWith<$Res> {
  factory _$$TranskripResponseImplCopyWith(_$TranskripResponseImpl value,
          $Res Function(_$TranskripResponseImpl) then) =
      __$$TranskripResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({TranskripModel data, String message});

  @override
  $TranskripModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$TranskripResponseImplCopyWithImpl<$Res>
    extends _$TranskripResponseCopyWithImpl<$Res, _$TranskripResponseImpl>
    implements _$$TranskripResponseImplCopyWith<$Res> {
  __$$TranskripResponseImplCopyWithImpl(_$TranskripResponseImpl _value,
      $Res Function(_$TranskripResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$TranskripResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as TranskripModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TranskripResponseImpl implements _TranskripResponse {
  const _$TranskripResponseImpl({required this.data, required this.message});

  factory _$TranskripResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TranskripResponseImplFromJson(json);

  @override
  final TranskripModel data;
  @override
  final String message;

  @override
  String toString() {
    return 'TranskripResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranskripResponseImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TranskripResponseImplCopyWith<_$TranskripResponseImpl> get copyWith =>
      __$$TranskripResponseImplCopyWithImpl<_$TranskripResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TranskripResponseImplToJson(
      this,
    );
  }
}

abstract class _TranskripResponse implements TranskripResponse {
  const factory _TranskripResponse(
      {required final TranskripModel data,
      required final String message}) = _$TranskripResponseImpl;

  factory _TranskripResponse.fromJson(Map<String, dynamic> json) =
      _$TranskripResponseImpl.fromJson;

  @override
  TranskripModel get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$TranskripResponseImplCopyWith<_$TranskripResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NilaiKelasModel _$NilaiKelasModelFromJson(Map<String, dynamic> json) {
  return _NilaiKelasModel.fromJson(json);
}

/// @nodoc
mixin _$NilaiKelasModel {
  @JsonKey(name: 'krs_id')
  int get krsId => throw _privateConstructorUsedError;
  @JsonKey(name: 'mahasiswa_id')
  int get mahasiswaId => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_mahasiswa')
  String get namaMahasiswa => throw _privateConstructorUsedError;
  String get nim => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_mk')
  String? get kodeMk => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_mk')
  String? get namaMk => throw _privateConstructorUsedError;
  int? get sks => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_tugas')
  double? get nilaiTugas => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_uts')
  double? get nilaiUts => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_uas')
  double? get nilaiUas => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_akhir')
  double? get nilaiAkhir => throw _privateConstructorUsedError;
  @JsonKey(name: 'nilai_huruf')
  String? get nilaiHuruf => throw _privateConstructorUsedError;
  @JsonKey(name: 'sudah_diproses')
  bool get sudahDiproses => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NilaiKelasModelCopyWith<NilaiKelasModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NilaiKelasModelCopyWith<$Res> {
  factory $NilaiKelasModelCopyWith(
          NilaiKelasModel value, $Res Function(NilaiKelasModel) then) =
      _$NilaiKelasModelCopyWithImpl<$Res, NilaiKelasModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      String nim,
      @JsonKey(name: 'kode_mk') String? kodeMk,
      @JsonKey(name: 'nama_mk') String? namaMk,
      int? sks,
      @JsonKey(name: 'nilai_tugas') double? nilaiTugas,
      @JsonKey(name: 'nilai_uts') double? nilaiUts,
      @JsonKey(name: 'nilai_uas') double? nilaiUas,
      @JsonKey(name: 'nilai_akhir') double? nilaiAkhir,
      @JsonKey(name: 'nilai_huruf') String? nilaiHuruf,
      @JsonKey(name: 'sudah_diproses') bool sudahDiproses});
}

/// @nodoc
class _$NilaiKelasModelCopyWithImpl<$Res, $Val extends NilaiKelasModel>
    implements $NilaiKelasModelCopyWith<$Res> {
  _$NilaiKelasModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? krsId = null,
    Object? mahasiswaId = null,
    Object? namaMahasiswa = null,
    Object? nim = null,
    Object? kodeMk = freezed,
    Object? namaMk = freezed,
    Object? sks = freezed,
    Object? nilaiTugas = freezed,
    Object? nilaiUts = freezed,
    Object? nilaiUas = freezed,
    Object? nilaiAkhir = freezed,
    Object? nilaiHuruf = freezed,
    Object? sudahDiproses = null,
  }) {
    return _then(_value.copyWith(
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int,
      mahasiswaId: null == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int,
      namaMahasiswa: null == namaMahasiswa
          ? _value.namaMahasiswa
          : namaMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
      nim: null == nim
          ? _value.nim
          : nim // ignore: cast_nullable_to_non_nullable
              as String,
      kodeMk: freezed == kodeMk
          ? _value.kodeMk
          : kodeMk // ignore: cast_nullable_to_non_nullable
              as String?,
      namaMk: freezed == namaMk
          ? _value.namaMk
          : namaMk // ignore: cast_nullable_to_non_nullable
              as String?,
      sks: freezed == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int?,
      nilaiTugas: freezed == nilaiTugas
          ? _value.nilaiTugas
          : nilaiTugas // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiUts: freezed == nilaiUts
          ? _value.nilaiUts
          : nilaiUts // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiUas: freezed == nilaiUas
          ? _value.nilaiUas
          : nilaiUas // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiAkhir: freezed == nilaiAkhir
          ? _value.nilaiAkhir
          : nilaiAkhir // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiHuruf: freezed == nilaiHuruf
          ? _value.nilaiHuruf
          : nilaiHuruf // ignore: cast_nullable_to_non_nullable
              as String?,
      sudahDiproses: null == sudahDiproses
          ? _value.sudahDiproses
          : sudahDiproses // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NilaiKelasModelImplCopyWith<$Res>
    implements $NilaiKelasModelCopyWith<$Res> {
  factory _$$NilaiKelasModelImplCopyWith(_$NilaiKelasModelImpl value,
          $Res Function(_$NilaiKelasModelImpl) then) =
      __$$NilaiKelasModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'krs_id') int krsId,
      @JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      String nim,
      @JsonKey(name: 'kode_mk') String? kodeMk,
      @JsonKey(name: 'nama_mk') String? namaMk,
      int? sks,
      @JsonKey(name: 'nilai_tugas') double? nilaiTugas,
      @JsonKey(name: 'nilai_uts') double? nilaiUts,
      @JsonKey(name: 'nilai_uas') double? nilaiUas,
      @JsonKey(name: 'nilai_akhir') double? nilaiAkhir,
      @JsonKey(name: 'nilai_huruf') String? nilaiHuruf,
      @JsonKey(name: 'sudah_diproses') bool sudahDiproses});
}

/// @nodoc
class __$$NilaiKelasModelImplCopyWithImpl<$Res>
    extends _$NilaiKelasModelCopyWithImpl<$Res, _$NilaiKelasModelImpl>
    implements _$$NilaiKelasModelImplCopyWith<$Res> {
  __$$NilaiKelasModelImplCopyWithImpl(
      _$NilaiKelasModelImpl _value, $Res Function(_$NilaiKelasModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? krsId = null,
    Object? mahasiswaId = null,
    Object? namaMahasiswa = null,
    Object? nim = null,
    Object? kodeMk = freezed,
    Object? namaMk = freezed,
    Object? sks = freezed,
    Object? nilaiTugas = freezed,
    Object? nilaiUts = freezed,
    Object? nilaiUas = freezed,
    Object? nilaiAkhir = freezed,
    Object? nilaiHuruf = freezed,
    Object? sudahDiproses = null,
  }) {
    return _then(_$NilaiKelasModelImpl(
      krsId: null == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int,
      mahasiswaId: null == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int,
      namaMahasiswa: null == namaMahasiswa
          ? _value.namaMahasiswa
          : namaMahasiswa // ignore: cast_nullable_to_non_nullable
              as String,
      nim: null == nim
          ? _value.nim
          : nim // ignore: cast_nullable_to_non_nullable
              as String,
      kodeMk: freezed == kodeMk
          ? _value.kodeMk
          : kodeMk // ignore: cast_nullable_to_non_nullable
              as String?,
      namaMk: freezed == namaMk
          ? _value.namaMk
          : namaMk // ignore: cast_nullable_to_non_nullable
              as String?,
      sks: freezed == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int?,
      nilaiTugas: freezed == nilaiTugas
          ? _value.nilaiTugas
          : nilaiTugas // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiUts: freezed == nilaiUts
          ? _value.nilaiUts
          : nilaiUts // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiUas: freezed == nilaiUas
          ? _value.nilaiUas
          : nilaiUas // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiAkhir: freezed == nilaiAkhir
          ? _value.nilaiAkhir
          : nilaiAkhir // ignore: cast_nullable_to_non_nullable
              as double?,
      nilaiHuruf: freezed == nilaiHuruf
          ? _value.nilaiHuruf
          : nilaiHuruf // ignore: cast_nullable_to_non_nullable
              as String?,
      sudahDiproses: null == sudahDiproses
          ? _value.sudahDiproses
          : sudahDiproses // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NilaiKelasModelImpl extends _NilaiKelasModel {
  const _$NilaiKelasModelImpl(
      {@JsonKey(name: 'krs_id') required this.krsId,
      @JsonKey(name: 'mahasiswa_id') required this.mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') required this.namaMahasiswa,
      required this.nim,
      @JsonKey(name: 'kode_mk') this.kodeMk,
      @JsonKey(name: 'nama_mk') this.namaMk,
      this.sks,
      @JsonKey(name: 'nilai_tugas') this.nilaiTugas,
      @JsonKey(name: 'nilai_uts') this.nilaiUts,
      @JsonKey(name: 'nilai_uas') this.nilaiUas,
      @JsonKey(name: 'nilai_akhir') this.nilaiAkhir,
      @JsonKey(name: 'nilai_huruf') this.nilaiHuruf,
      @JsonKey(name: 'sudah_diproses') this.sudahDiproses = false})
      : super._();

  factory _$NilaiKelasModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NilaiKelasModelImplFromJson(json);

  @override
  @JsonKey(name: 'krs_id')
  final int krsId;
  @override
  @JsonKey(name: 'mahasiswa_id')
  final int mahasiswaId;
  @override
  @JsonKey(name: 'nama_mahasiswa')
  final String namaMahasiswa;
  @override
  final String nim;
  @override
  @JsonKey(name: 'kode_mk')
  final String? kodeMk;
  @override
  @JsonKey(name: 'nama_mk')
  final String? namaMk;
  @override
  final int? sks;
  @override
  @JsonKey(name: 'nilai_tugas')
  final double? nilaiTugas;
  @override
  @JsonKey(name: 'nilai_uts')
  final double? nilaiUts;
  @override
  @JsonKey(name: 'nilai_uas')
  final double? nilaiUas;
  @override
  @JsonKey(name: 'nilai_akhir')
  final double? nilaiAkhir;
  @override
  @JsonKey(name: 'nilai_huruf')
  final String? nilaiHuruf;
  @override
  @JsonKey(name: 'sudah_diproses')
  final bool sudahDiproses;

  @override
  String toString() {
    return 'NilaiKelasModel(krsId: $krsId, mahasiswaId: $mahasiswaId, namaMahasiswa: $namaMahasiswa, nim: $nim, kodeMk: $kodeMk, namaMk: $namaMk, sks: $sks, nilaiTugas: $nilaiTugas, nilaiUts: $nilaiUts, nilaiUas: $nilaiUas, nilaiAkhir: $nilaiAkhir, nilaiHuruf: $nilaiHuruf, sudahDiproses: $sudahDiproses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NilaiKelasModelImpl &&
            (identical(other.krsId, krsId) || other.krsId == krsId) &&
            (identical(other.mahasiswaId, mahasiswaId) ||
                other.mahasiswaId == mahasiswaId) &&
            (identical(other.namaMahasiswa, namaMahasiswa) ||
                other.namaMahasiswa == namaMahasiswa) &&
            (identical(other.nim, nim) || other.nim == nim) &&
            (identical(other.kodeMk, kodeMk) || other.kodeMk == kodeMk) &&
            (identical(other.namaMk, namaMk) || other.namaMk == namaMk) &&
            (identical(other.sks, sks) || other.sks == sks) &&
            (identical(other.nilaiTugas, nilaiTugas) ||
                other.nilaiTugas == nilaiTugas) &&
            (identical(other.nilaiUts, nilaiUts) ||
                other.nilaiUts == nilaiUts) &&
            (identical(other.nilaiUas, nilaiUas) ||
                other.nilaiUas == nilaiUas) &&
            (identical(other.nilaiAkhir, nilaiAkhir) ||
                other.nilaiAkhir == nilaiAkhir) &&
            (identical(other.nilaiHuruf, nilaiHuruf) ||
                other.nilaiHuruf == nilaiHuruf) &&
            (identical(other.sudahDiproses, sudahDiproses) ||
                other.sudahDiproses == sudahDiproses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      krsId,
      mahasiswaId,
      namaMahasiswa,
      nim,
      kodeMk,
      namaMk,
      sks,
      nilaiTugas,
      nilaiUts,
      nilaiUas,
      nilaiAkhir,
      nilaiHuruf,
      sudahDiproses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NilaiKelasModelImplCopyWith<_$NilaiKelasModelImpl> get copyWith =>
      __$$NilaiKelasModelImplCopyWithImpl<_$NilaiKelasModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NilaiKelasModelImplToJson(
      this,
    );
  }
}

abstract class _NilaiKelasModel extends NilaiKelasModel {
  const factory _NilaiKelasModel(
          {@JsonKey(name: 'krs_id') required final int krsId,
          @JsonKey(name: 'mahasiswa_id') required final int mahasiswaId,
          @JsonKey(name: 'nama_mahasiswa') required final String namaMahasiswa,
          required final String nim,
          @JsonKey(name: 'kode_mk') final String? kodeMk,
          @JsonKey(name: 'nama_mk') final String? namaMk,
          final int? sks,
          @JsonKey(name: 'nilai_tugas') final double? nilaiTugas,
          @JsonKey(name: 'nilai_uts') final double? nilaiUts,
          @JsonKey(name: 'nilai_uas') final double? nilaiUas,
          @JsonKey(name: 'nilai_akhir') final double? nilaiAkhir,
          @JsonKey(name: 'nilai_huruf') final String? nilaiHuruf,
          @JsonKey(name: 'sudah_diproses') final bool sudahDiproses}) =
      _$NilaiKelasModelImpl;
  const _NilaiKelasModel._() : super._();

  factory _NilaiKelasModel.fromJson(Map<String, dynamic> json) =
      _$NilaiKelasModelImpl.fromJson;

  @override
  @JsonKey(name: 'krs_id')
  int get krsId;
  @override
  @JsonKey(name: 'mahasiswa_id')
  int get mahasiswaId;
  @override
  @JsonKey(name: 'nama_mahasiswa')
  String get namaMahasiswa;
  @override
  String get nim;
  @override
  @JsonKey(name: 'kode_mk')
  String? get kodeMk;
  @override
  @JsonKey(name: 'nama_mk')
  String? get namaMk;
  @override
  int? get sks;
  @override
  @JsonKey(name: 'nilai_tugas')
  double? get nilaiTugas;
  @override
  @JsonKey(name: 'nilai_uts')
  double? get nilaiUts;
  @override
  @JsonKey(name: 'nilai_uas')
  double? get nilaiUas;
  @override
  @JsonKey(name: 'nilai_akhir')
  double? get nilaiAkhir;
  @override
  @JsonKey(name: 'nilai_huruf')
  String? get nilaiHuruf;
  @override
  @JsonKey(name: 'sudah_diproses')
  bool get sudahDiproses;
  @override
  @JsonKey(ignore: true)
  _$$NilaiKelasModelImplCopyWith<_$NilaiKelasModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NilaiKelasResponse _$NilaiKelasResponseFromJson(Map<String, dynamic> json) {
  return _NilaiKelasResponse.fromJson(json);
}

/// @nodoc
mixin _$NilaiKelasResponse {
  List<NilaiKelasModel> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NilaiKelasResponseCopyWith<NilaiKelasResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NilaiKelasResponseCopyWith<$Res> {
  factory $NilaiKelasResponseCopyWith(
          NilaiKelasResponse value, $Res Function(NilaiKelasResponse) then) =
      _$NilaiKelasResponseCopyWithImpl<$Res, NilaiKelasResponse>;
  @useResult
  $Res call({List<NilaiKelasModel> data, String message});
}

/// @nodoc
class _$NilaiKelasResponseCopyWithImpl<$Res, $Val extends NilaiKelasResponse>
    implements $NilaiKelasResponseCopyWith<$Res> {
  _$NilaiKelasResponseCopyWithImpl(this._value, this._then);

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
              as List<NilaiKelasModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NilaiKelasResponseImplCopyWith<$Res>
    implements $NilaiKelasResponseCopyWith<$Res> {
  factory _$$NilaiKelasResponseImplCopyWith(_$NilaiKelasResponseImpl value,
          $Res Function(_$NilaiKelasResponseImpl) then) =
      __$$NilaiKelasResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<NilaiKelasModel> data, String message});
}

/// @nodoc
class __$$NilaiKelasResponseImplCopyWithImpl<$Res>
    extends _$NilaiKelasResponseCopyWithImpl<$Res, _$NilaiKelasResponseImpl>
    implements _$$NilaiKelasResponseImplCopyWith<$Res> {
  __$$NilaiKelasResponseImplCopyWithImpl(_$NilaiKelasResponseImpl _value,
      $Res Function(_$NilaiKelasResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$NilaiKelasResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<NilaiKelasModel>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NilaiKelasResponseImpl implements _NilaiKelasResponse {
  const _$NilaiKelasResponseImpl(
      {required final List<NilaiKelasModel> data, required this.message})
      : _data = data;

  factory _$NilaiKelasResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NilaiKelasResponseImplFromJson(json);

  final List<NilaiKelasModel> _data;
  @override
  List<NilaiKelasModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final String message;

  @override
  String toString() {
    return 'NilaiKelasResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NilaiKelasResponseImpl &&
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
  _$$NilaiKelasResponseImplCopyWith<_$NilaiKelasResponseImpl> get copyWith =>
      __$$NilaiKelasResponseImplCopyWithImpl<_$NilaiKelasResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NilaiKelasResponseImplToJson(
      this,
    );
  }
}

abstract class _NilaiKelasResponse implements NilaiKelasResponse {
  const factory _NilaiKelasResponse(
      {required final List<NilaiKelasModel> data,
      required final String message}) = _$NilaiKelasResponseImpl;

  factory _NilaiKelasResponse.fromJson(Map<String, dynamic> json) =
      _$NilaiKelasResponseImpl.fromJson;

  @override
  List<NilaiKelasModel> get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$NilaiKelasResponseImplCopyWith<_$NilaiKelasResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NilaiBulkResponse _$NilaiBulkResponseFromJson(Map<String, dynamic> json) {
  return _NilaiBulkResponse.fromJson(json);
}

/// @nodoc
mixin _$NilaiBulkResponse {
  Map<String, dynamic> get data =>
      throw _privateConstructorUsedError; // Backend returns {success_count, failed_count}
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NilaiBulkResponseCopyWith<NilaiBulkResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NilaiBulkResponseCopyWith<$Res> {
  factory $NilaiBulkResponseCopyWith(
          NilaiBulkResponse value, $Res Function(NilaiBulkResponse) then) =
      _$NilaiBulkResponseCopyWithImpl<$Res, NilaiBulkResponse>;
  @useResult
  $Res call({Map<String, dynamic> data, String message});
}

/// @nodoc
class _$NilaiBulkResponseCopyWithImpl<$Res, $Val extends NilaiBulkResponse>
    implements $NilaiBulkResponseCopyWith<$Res> {
  _$NilaiBulkResponseCopyWithImpl(this._value, this._then);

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
              as Map<String, dynamic>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NilaiBulkResponseImplCopyWith<$Res>
    implements $NilaiBulkResponseCopyWith<$Res> {
  factory _$$NilaiBulkResponseImplCopyWith(_$NilaiBulkResponseImpl value,
          $Res Function(_$NilaiBulkResponseImpl) then) =
      __$$NilaiBulkResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, dynamic> data, String message});
}

/// @nodoc
class __$$NilaiBulkResponseImplCopyWithImpl<$Res>
    extends _$NilaiBulkResponseCopyWithImpl<$Res, _$NilaiBulkResponseImpl>
    implements _$$NilaiBulkResponseImplCopyWith<$Res> {
  __$$NilaiBulkResponseImplCopyWithImpl(_$NilaiBulkResponseImpl _value,
      $Res Function(_$NilaiBulkResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? message = null,
  }) {
    return _then(_$NilaiBulkResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NilaiBulkResponseImpl implements _NilaiBulkResponse {
  const _$NilaiBulkResponseImpl(
      {required final Map<String, dynamic> data, required this.message})
      : _data = data;

  factory _$NilaiBulkResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NilaiBulkResponseImplFromJson(json);

  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

// Backend returns {success_count, failed_count}
  @override
  final String message;

  @override
  String toString() {
    return 'NilaiBulkResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NilaiBulkResponseImpl &&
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
  _$$NilaiBulkResponseImplCopyWith<_$NilaiBulkResponseImpl> get copyWith =>
      __$$NilaiBulkResponseImplCopyWithImpl<_$NilaiBulkResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NilaiBulkResponseImplToJson(
      this,
    );
  }
}

abstract class _NilaiBulkResponse implements NilaiBulkResponse {
  const factory _NilaiBulkResponse(
      {required final Map<String, dynamic> data,
      required final String message}) = _$NilaiBulkResponseImpl;

  factory _NilaiBulkResponse.fromJson(Map<String, dynamic> json) =
      _$NilaiBulkResponseImpl.fromJson;

  @override
  Map<String, dynamic> get data;
  @override // Backend returns {success_count, failed_count}
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$NilaiBulkResponseImplCopyWith<_$NilaiBulkResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
