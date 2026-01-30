// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jadwal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

JadwalModel _$JadwalModelFromJson(Map<String, dynamic> json) {
  return _JadwalModel.fromJson(json);
}

/// @nodoc
mixin _$JadwalModel {
  @JsonKey(name: 'jadwal_id')
  int get jadwalId => throw _privateConstructorUsedError;
  @JsonKey(name: 'krs_id')
  int? get krsId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kelas_id')
  int get kelasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_kelas')
  String get namaKelas => throw _privateConstructorUsedError;
  @JsonKey(name: 'mata_kuliah')
  String get mataKuliah => throw _privateConstructorUsedError;
  @JsonKey(name: 'kode_mk')
  String get kodeMk => throw _privateConstructorUsedError;
  int get sks => throw _privateConstructorUsedError;
  String get dosen => throw _privateConstructorUsedError;
  String get hari => throw _privateConstructorUsedError;
  @JsonKey(name: 'jam_mulai')
  String get jamMulai => throw _privateConstructorUsedError;
  @JsonKey(name: 'jam_selesai')
  String get jamSelesai => throw _privateConstructorUsedError;
  @JsonKey(name: 'ruangan_id')
  int? get ruanganId => throw _privateConstructorUsedError;
  String get ruangan => throw _privateConstructorUsedError;
  @JsonKey(name: 'tahun_akademik')
  String get tahunAkademik => throw _privateConstructorUsedError;
  @JsonKey(name: 'pertemuan_ke')
  int? get pertemuanKe => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $JadwalModelCopyWith<JadwalModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JadwalModelCopyWith<$Res> {
  factory $JadwalModelCopyWith(
          JadwalModel value, $Res Function(JadwalModel) then) =
      _$JadwalModelCopyWithImpl<$Res, JadwalModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'jadwal_id') int jadwalId,
      @JsonKey(name: 'krs_id') int? krsId,
      @JsonKey(name: 'kelas_id') int kelasId,
      @JsonKey(name: 'nama_kelas') String namaKelas,
      @JsonKey(name: 'mata_kuliah') String mataKuliah,
      @JsonKey(name: 'kode_mk') String kodeMk,
      int sks,
      String dosen,
      String hari,
      @JsonKey(name: 'jam_mulai') String jamMulai,
      @JsonKey(name: 'jam_selesai') String jamSelesai,
      @JsonKey(name: 'ruangan_id') int? ruanganId,
      String ruangan,
      @JsonKey(name: 'tahun_akademik') String tahunAkademik,
      @JsonKey(name: 'pertemuan_ke') int? pertemuanKe});
}

/// @nodoc
class _$JadwalModelCopyWithImpl<$Res, $Val extends JadwalModel>
    implements $JadwalModelCopyWith<$Res> {
  _$JadwalModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jadwalId = null,
    Object? krsId = freezed,
    Object? kelasId = null,
    Object? namaKelas = null,
    Object? mataKuliah = null,
    Object? kodeMk = null,
    Object? sks = null,
    Object? dosen = null,
    Object? hari = null,
    Object? jamMulai = null,
    Object? jamSelesai = null,
    Object? ruanganId = freezed,
    Object? ruangan = null,
    Object? tahunAkademik = null,
    Object? pertemuanKe = freezed,
  }) {
    return _then(_value.copyWith(
      jadwalId: null == jadwalId
          ? _value.jadwalId
          : jadwalId // ignore: cast_nullable_to_non_nullable
              as int,
      krsId: freezed == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      sks: null == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int,
      dosen: null == dosen
          ? _value.dosen
          : dosen // ignore: cast_nullable_to_non_nullable
              as String,
      hari: null == hari
          ? _value.hari
          : hari // ignore: cast_nullable_to_non_nullable
              as String,
      jamMulai: null == jamMulai
          ? _value.jamMulai
          : jamMulai // ignore: cast_nullable_to_non_nullable
              as String,
      jamSelesai: null == jamSelesai
          ? _value.jamSelesai
          : jamSelesai // ignore: cast_nullable_to_non_nullable
              as String,
      ruanganId: freezed == ruanganId
          ? _value.ruanganId
          : ruanganId // ignore: cast_nullable_to_non_nullable
              as int?,
      ruangan: null == ruangan
          ? _value.ruangan
          : ruangan // ignore: cast_nullable_to_non_nullable
              as String,
      tahunAkademik: null == tahunAkademik
          ? _value.tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as String,
      pertemuanKe: freezed == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$JadwalModelImplCopyWith<$Res>
    implements $JadwalModelCopyWith<$Res> {
  factory _$$JadwalModelImplCopyWith(
          _$JadwalModelImpl value, $Res Function(_$JadwalModelImpl) then) =
      __$$JadwalModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'jadwal_id') int jadwalId,
      @JsonKey(name: 'krs_id') int? krsId,
      @JsonKey(name: 'kelas_id') int kelasId,
      @JsonKey(name: 'nama_kelas') String namaKelas,
      @JsonKey(name: 'mata_kuliah') String mataKuliah,
      @JsonKey(name: 'kode_mk') String kodeMk,
      int sks,
      String dosen,
      String hari,
      @JsonKey(name: 'jam_mulai') String jamMulai,
      @JsonKey(name: 'jam_selesai') String jamSelesai,
      @JsonKey(name: 'ruangan_id') int? ruanganId,
      String ruangan,
      @JsonKey(name: 'tahun_akademik') String tahunAkademik,
      @JsonKey(name: 'pertemuan_ke') int? pertemuanKe});
}

/// @nodoc
class __$$JadwalModelImplCopyWithImpl<$Res>
    extends _$JadwalModelCopyWithImpl<$Res, _$JadwalModelImpl>
    implements _$$JadwalModelImplCopyWith<$Res> {
  __$$JadwalModelImplCopyWithImpl(
      _$JadwalModelImpl _value, $Res Function(_$JadwalModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jadwalId = null,
    Object? krsId = freezed,
    Object? kelasId = null,
    Object? namaKelas = null,
    Object? mataKuliah = null,
    Object? kodeMk = null,
    Object? sks = null,
    Object? dosen = null,
    Object? hari = null,
    Object? jamMulai = null,
    Object? jamSelesai = null,
    Object? ruanganId = freezed,
    Object? ruangan = null,
    Object? tahunAkademik = null,
    Object? pertemuanKe = freezed,
  }) {
    return _then(_$JadwalModelImpl(
      jadwalId: null == jadwalId
          ? _value.jadwalId
          : jadwalId // ignore: cast_nullable_to_non_nullable
              as int,
      krsId: freezed == krsId
          ? _value.krsId
          : krsId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      sks: null == sks
          ? _value.sks
          : sks // ignore: cast_nullable_to_non_nullable
              as int,
      dosen: null == dosen
          ? _value.dosen
          : dosen // ignore: cast_nullable_to_non_nullable
              as String,
      hari: null == hari
          ? _value.hari
          : hari // ignore: cast_nullable_to_non_nullable
              as String,
      jamMulai: null == jamMulai
          ? _value.jamMulai
          : jamMulai // ignore: cast_nullable_to_non_nullable
              as String,
      jamSelesai: null == jamSelesai
          ? _value.jamSelesai
          : jamSelesai // ignore: cast_nullable_to_non_nullable
              as String,
      ruanganId: freezed == ruanganId
          ? _value.ruanganId
          : ruanganId // ignore: cast_nullable_to_non_nullable
              as int?,
      ruangan: null == ruangan
          ? _value.ruangan
          : ruangan // ignore: cast_nullable_to_non_nullable
              as String,
      tahunAkademik: null == tahunAkademik
          ? _value.tahunAkademik
          : tahunAkademik // ignore: cast_nullable_to_non_nullable
              as String,
      pertemuanKe: freezed == pertemuanKe
          ? _value.pertemuanKe
          : pertemuanKe // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$JadwalModelImpl implements _JadwalModel {
  const _$JadwalModelImpl(
      {@JsonKey(name: 'jadwal_id') required this.jadwalId,
      @JsonKey(name: 'krs_id') this.krsId,
      @JsonKey(name: 'kelas_id') required this.kelasId,
      @JsonKey(name: 'nama_kelas') required this.namaKelas,
      @JsonKey(name: 'mata_kuliah') required this.mataKuliah,
      @JsonKey(name: 'kode_mk') required this.kodeMk,
      required this.sks,
      required this.dosen,
      required this.hari,
      @JsonKey(name: 'jam_mulai') required this.jamMulai,
      @JsonKey(name: 'jam_selesai') required this.jamSelesai,
      @JsonKey(name: 'ruangan_id') this.ruanganId,
      required this.ruangan,
      @JsonKey(name: 'tahun_akademik') required this.tahunAkademik,
      @JsonKey(name: 'pertemuan_ke') this.pertemuanKe});

  factory _$JadwalModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$JadwalModelImplFromJson(json);

  @override
  @JsonKey(name: 'jadwal_id')
  final int jadwalId;
  @override
  @JsonKey(name: 'krs_id')
  final int? krsId;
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
  final int sks;
  @override
  final String dosen;
  @override
  final String hari;
  @override
  @JsonKey(name: 'jam_mulai')
  final String jamMulai;
  @override
  @JsonKey(name: 'jam_selesai')
  final String jamSelesai;
  @override
  @JsonKey(name: 'ruangan_id')
  final int? ruanganId;
  @override
  final String ruangan;
  @override
  @JsonKey(name: 'tahun_akademik')
  final String tahunAkademik;
  @override
  @JsonKey(name: 'pertemuan_ke')
  final int? pertemuanKe;

  @override
  String toString() {
    return 'JadwalModel(jadwalId: $jadwalId, krsId: $krsId, kelasId: $kelasId, namaKelas: $namaKelas, mataKuliah: $mataKuliah, kodeMk: $kodeMk, sks: $sks, dosen: $dosen, hari: $hari, jamMulai: $jamMulai, jamSelesai: $jamSelesai, ruanganId: $ruanganId, ruangan: $ruangan, tahunAkademik: $tahunAkademik, pertemuanKe: $pertemuanKe)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JadwalModelImpl &&
            (identical(other.jadwalId, jadwalId) ||
                other.jadwalId == jadwalId) &&
            (identical(other.krsId, krsId) || other.krsId == krsId) &&
            (identical(other.kelasId, kelasId) || other.kelasId == kelasId) &&
            (identical(other.namaKelas, namaKelas) ||
                other.namaKelas == namaKelas) &&
            (identical(other.mataKuliah, mataKuliah) ||
                other.mataKuliah == mataKuliah) &&
            (identical(other.kodeMk, kodeMk) || other.kodeMk == kodeMk) &&
            (identical(other.sks, sks) || other.sks == sks) &&
            (identical(other.dosen, dosen) || other.dosen == dosen) &&
            (identical(other.hari, hari) || other.hari == hari) &&
            (identical(other.jamMulai, jamMulai) ||
                other.jamMulai == jamMulai) &&
            (identical(other.jamSelesai, jamSelesai) ||
                other.jamSelesai == jamSelesai) &&
            (identical(other.ruanganId, ruanganId) ||
                other.ruanganId == ruanganId) &&
            (identical(other.ruangan, ruangan) || other.ruangan == ruangan) &&
            (identical(other.tahunAkademik, tahunAkademik) ||
                other.tahunAkademik == tahunAkademik) &&
            (identical(other.pertemuanKe, pertemuanKe) ||
                other.pertemuanKe == pertemuanKe));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      jadwalId,
      krsId,
      kelasId,
      namaKelas,
      mataKuliah,
      kodeMk,
      sks,
      dosen,
      hari,
      jamMulai,
      jamSelesai,
      ruanganId,
      ruangan,
      tahunAkademik,
      pertemuanKe);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$JadwalModelImplCopyWith<_$JadwalModelImpl> get copyWith =>
      __$$JadwalModelImplCopyWithImpl<_$JadwalModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JadwalModelImplToJson(
      this,
    );
  }
}

abstract class _JadwalModel implements JadwalModel {
  const factory _JadwalModel(
          {@JsonKey(name: 'jadwal_id') required final int jadwalId,
          @JsonKey(name: 'krs_id') final int? krsId,
          @JsonKey(name: 'kelas_id') required final int kelasId,
          @JsonKey(name: 'nama_kelas') required final String namaKelas,
          @JsonKey(name: 'mata_kuliah') required final String mataKuliah,
          @JsonKey(name: 'kode_mk') required final String kodeMk,
          required final int sks,
          required final String dosen,
          required final String hari,
          @JsonKey(name: 'jam_mulai') required final String jamMulai,
          @JsonKey(name: 'jam_selesai') required final String jamSelesai,
          @JsonKey(name: 'ruangan_id') final int? ruanganId,
          required final String ruangan,
          @JsonKey(name: 'tahun_akademik') required final String tahunAkademik,
          @JsonKey(name: 'pertemuan_ke') final int? pertemuanKe}) =
      _$JadwalModelImpl;

  factory _JadwalModel.fromJson(Map<String, dynamic> json) =
      _$JadwalModelImpl.fromJson;

  @override
  @JsonKey(name: 'jadwal_id')
  int get jadwalId;
  @override
  @JsonKey(name: 'krs_id')
  int? get krsId;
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
  int get sks;
  @override
  String get dosen;
  @override
  String get hari;
  @override
  @JsonKey(name: 'jam_mulai')
  String get jamMulai;
  @override
  @JsonKey(name: 'jam_selesai')
  String get jamSelesai;
  @override
  @JsonKey(name: 'ruangan_id')
  int? get ruanganId;
  @override
  String get ruangan;
  @override
  @JsonKey(name: 'tahun_akademik')
  String get tahunAkademik;
  @override
  @JsonKey(name: 'pertemuan_ke')
  int? get pertemuanKe;
  @override
  @JsonKey(ignore: true)
  _$$JadwalModelImplCopyWith<_$JadwalModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JadwalResponse _$JadwalResponseFromJson(Map<String, dynamic> json) {
  return _JadwalResponse.fromJson(json);
}

/// @nodoc
mixin _$JadwalResponse {
  String get message => throw _privateConstructorUsedError;
  List<JadwalModel> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $JadwalResponseCopyWith<JadwalResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JadwalResponseCopyWith<$Res> {
  factory $JadwalResponseCopyWith(
          JadwalResponse value, $Res Function(JadwalResponse) then) =
      _$JadwalResponseCopyWithImpl<$Res, JadwalResponse>;
  @useResult
  $Res call({String message, List<JadwalModel> data});
}

/// @nodoc
class _$JadwalResponseCopyWithImpl<$Res, $Val extends JadwalResponse>
    implements $JadwalResponseCopyWith<$Res> {
  _$JadwalResponseCopyWithImpl(this._value, this._then);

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
              as List<JadwalModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$JadwalResponseImplCopyWith<$Res>
    implements $JadwalResponseCopyWith<$Res> {
  factory _$$JadwalResponseImplCopyWith(_$JadwalResponseImpl value,
          $Res Function(_$JadwalResponseImpl) then) =
      __$$JadwalResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, List<JadwalModel> data});
}

/// @nodoc
class __$$JadwalResponseImplCopyWithImpl<$Res>
    extends _$JadwalResponseCopyWithImpl<$Res, _$JadwalResponseImpl>
    implements _$$JadwalResponseImplCopyWith<$Res> {
  __$$JadwalResponseImplCopyWithImpl(
      _$JadwalResponseImpl _value, $Res Function(_$JadwalResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$JadwalResponseImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<JadwalModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$JadwalResponseImpl implements _JadwalResponse {
  const _$JadwalResponseImpl(
      {required this.message, required final List<JadwalModel> data})
      : _data = data;

  factory _$JadwalResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$JadwalResponseImplFromJson(json);

  @override
  final String message;
  final List<JadwalModel> _data;
  @override
  List<JadwalModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'JadwalResponse(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JadwalResponseImpl &&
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
  _$$JadwalResponseImplCopyWith<_$JadwalResponseImpl> get copyWith =>
      __$$JadwalResponseImplCopyWithImpl<_$JadwalResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JadwalResponseImplToJson(
      this,
    );
  }
}

abstract class _JadwalResponse implements JadwalResponse {
  const factory _JadwalResponse(
      {required final String message,
      required final List<JadwalModel> data}) = _$JadwalResponseImpl;

  factory _JadwalResponse.fromJson(Map<String, dynamic> json) =
      _$JadwalResponseImpl.fromJson;

  @override
  String get message;
  @override
  List<JadwalModel> get data;
  @override
  @JsonKey(ignore: true)
  _$$JadwalResponseImplCopyWith<_$JadwalResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
