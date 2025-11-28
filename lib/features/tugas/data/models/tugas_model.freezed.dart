// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tugas_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TugasModel _$TugasModelFromJson(Map<String, dynamic> json) {
  return _TugasModel.fromJson(json);
}

/// @nodoc
mixin _$TugasModel {
  @JsonKey(name: 'tugas_id')
  int get tugasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'kelas_id')
  int get kelasId => throw _privateConstructorUsedError;
  String get judul => throw _privateConstructorUsedError;
  String get deskripsi => throw _privateConstructorUsedError;
  String get deadline => throw _privateConstructorUsedError;
  String get jenis => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_soal')
  String get fileSoal => throw _privateConstructorUsedError;
  double? get nilai => throw _privateConstructorUsedError;
  @JsonKey(name: 'komentar_dosen')
  String? get komentarDosen => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_tugas')
  String? get fileTugas => throw _privateConstructorUsedError;
  String? get catatan => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TugasModelCopyWith<TugasModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TugasModelCopyWith<$Res> {
  factory $TugasModelCopyWith(
          TugasModel value, $Res Function(TugasModel) then) =
      _$TugasModelCopyWithImpl<$Res, TugasModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'tugas_id') int tugasId,
      @JsonKey(name: 'kelas_id') int kelasId,
      String judul,
      String deskripsi,
      String deadline,
      String jenis,
      @JsonKey(name: 'file_soal') String fileSoal,
      double? nilai,
      @JsonKey(name: 'komentar_dosen') String? komentarDosen,
      @JsonKey(name: 'file_tugas') String? fileTugas,
      String? catatan});
}

/// @nodoc
class _$TugasModelCopyWithImpl<$Res, $Val extends TugasModel>
    implements $TugasModelCopyWith<$Res> {
  _$TugasModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tugasId = null,
    Object? kelasId = null,
    Object? judul = null,
    Object? deskripsi = null,
    Object? deadline = null,
    Object? jenis = null,
    Object? fileSoal = null,
    Object? nilai = freezed,
    Object? komentarDosen = freezed,
    Object? fileTugas = freezed,
    Object? catatan = freezed,
  }) {
    return _then(_value.copyWith(
      tugasId: null == tugasId
          ? _value.tugasId
          : tugasId // ignore: cast_nullable_to_non_nullable
              as int,
      kelasId: null == kelasId
          ? _value.kelasId
          : kelasId // ignore: cast_nullable_to_non_nullable
              as int,
      judul: null == judul
          ? _value.judul
          : judul // ignore: cast_nullable_to_non_nullable
              as String,
      deskripsi: null == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String,
      deadline: null == deadline
          ? _value.deadline
          : deadline // ignore: cast_nullable_to_non_nullable
              as String,
      jenis: null == jenis
          ? _value.jenis
          : jenis // ignore: cast_nullable_to_non_nullable
              as String,
      fileSoal: null == fileSoal
          ? _value.fileSoal
          : fileSoal // ignore: cast_nullable_to_non_nullable
              as String,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as double?,
      komentarDosen: freezed == komentarDosen
          ? _value.komentarDosen
          : komentarDosen // ignore: cast_nullable_to_non_nullable
              as String?,
      fileTugas: freezed == fileTugas
          ? _value.fileTugas
          : fileTugas // ignore: cast_nullable_to_non_nullable
              as String?,
      catatan: freezed == catatan
          ? _value.catatan
          : catatan // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TugasModelImplCopyWith<$Res>
    implements $TugasModelCopyWith<$Res> {
  factory _$$TugasModelImplCopyWith(
          _$TugasModelImpl value, $Res Function(_$TugasModelImpl) then) =
      __$$TugasModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'tugas_id') int tugasId,
      @JsonKey(name: 'kelas_id') int kelasId,
      String judul,
      String deskripsi,
      String deadline,
      String jenis,
      @JsonKey(name: 'file_soal') String fileSoal,
      double? nilai,
      @JsonKey(name: 'komentar_dosen') String? komentarDosen,
      @JsonKey(name: 'file_tugas') String? fileTugas,
      String? catatan});
}

/// @nodoc
class __$$TugasModelImplCopyWithImpl<$Res>
    extends _$TugasModelCopyWithImpl<$Res, _$TugasModelImpl>
    implements _$$TugasModelImplCopyWith<$Res> {
  __$$TugasModelImplCopyWithImpl(
      _$TugasModelImpl _value, $Res Function(_$TugasModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tugasId = null,
    Object? kelasId = null,
    Object? judul = null,
    Object? deskripsi = null,
    Object? deadline = null,
    Object? jenis = null,
    Object? fileSoal = null,
    Object? nilai = freezed,
    Object? komentarDosen = freezed,
    Object? fileTugas = freezed,
    Object? catatan = freezed,
  }) {
    return _then(_$TugasModelImpl(
      tugasId: null == tugasId
          ? _value.tugasId
          : tugasId // ignore: cast_nullable_to_non_nullable
              as int,
      kelasId: null == kelasId
          ? _value.kelasId
          : kelasId // ignore: cast_nullable_to_non_nullable
              as int,
      judul: null == judul
          ? _value.judul
          : judul // ignore: cast_nullable_to_non_nullable
              as String,
      deskripsi: null == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String,
      deadline: null == deadline
          ? _value.deadline
          : deadline // ignore: cast_nullable_to_non_nullable
              as String,
      jenis: null == jenis
          ? _value.jenis
          : jenis // ignore: cast_nullable_to_non_nullable
              as String,
      fileSoal: null == fileSoal
          ? _value.fileSoal
          : fileSoal // ignore: cast_nullable_to_non_nullable
              as String,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as double?,
      komentarDosen: freezed == komentarDosen
          ? _value.komentarDosen
          : komentarDosen // ignore: cast_nullable_to_non_nullable
              as String?,
      fileTugas: freezed == fileTugas
          ? _value.fileTugas
          : fileTugas // ignore: cast_nullable_to_non_nullable
              as String?,
      catatan: freezed == catatan
          ? _value.catatan
          : catatan // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TugasModelImpl implements _TugasModel {
  const _$TugasModelImpl(
      {@JsonKey(name: 'tugas_id') required this.tugasId,
      @JsonKey(name: 'kelas_id') required this.kelasId,
      required this.judul,
      required this.deskripsi,
      required this.deadline,
      required this.jenis,
      @JsonKey(name: 'file_soal') required this.fileSoal,
      this.nilai,
      @JsonKey(name: 'komentar_dosen') this.komentarDosen,
      @JsonKey(name: 'file_tugas') this.fileTugas,
      this.catatan});

  factory _$TugasModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TugasModelImplFromJson(json);

  @override
  @JsonKey(name: 'tugas_id')
  final int tugasId;
  @override
  @JsonKey(name: 'kelas_id')
  final int kelasId;
  @override
  final String judul;
  @override
  final String deskripsi;
  @override
  final String deadline;
  @override
  final String jenis;
  @override
  @JsonKey(name: 'file_soal')
  final String fileSoal;
  @override
  final double? nilai;
  @override
  @JsonKey(name: 'komentar_dosen')
  final String? komentarDosen;
  @override
  @JsonKey(name: 'file_tugas')
  final String? fileTugas;
  @override
  final String? catatan;

  @override
  String toString() {
    return 'TugasModel(tugasId: $tugasId, kelasId: $kelasId, judul: $judul, deskripsi: $deskripsi, deadline: $deadline, jenis: $jenis, fileSoal: $fileSoal, nilai: $nilai, komentarDosen: $komentarDosen, fileTugas: $fileTugas, catatan: $catatan)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TugasModelImpl &&
            (identical(other.tugasId, tugasId) || other.tugasId == tugasId) &&
            (identical(other.kelasId, kelasId) || other.kelasId == kelasId) &&
            (identical(other.judul, judul) || other.judul == judul) &&
            (identical(other.deskripsi, deskripsi) ||
                other.deskripsi == deskripsi) &&
            (identical(other.deadline, deadline) ||
                other.deadline == deadline) &&
            (identical(other.jenis, jenis) || other.jenis == jenis) &&
            (identical(other.fileSoal, fileSoal) ||
                other.fileSoal == fileSoal) &&
            (identical(other.nilai, nilai) || other.nilai == nilai) &&
            (identical(other.komentarDosen, komentarDosen) ||
                other.komentarDosen == komentarDosen) &&
            (identical(other.fileTugas, fileTugas) ||
                other.fileTugas == fileTugas) &&
            (identical(other.catatan, catatan) || other.catatan == catatan));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      tugasId,
      kelasId,
      judul,
      deskripsi,
      deadline,
      jenis,
      fileSoal,
      nilai,
      komentarDosen,
      fileTugas,
      catatan);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TugasModelImplCopyWith<_$TugasModelImpl> get copyWith =>
      __$$TugasModelImplCopyWithImpl<_$TugasModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TugasModelImplToJson(
      this,
    );
  }
}

abstract class _TugasModel implements TugasModel {
  const factory _TugasModel(
      {@JsonKey(name: 'tugas_id') required final int tugasId,
      @JsonKey(name: 'kelas_id') required final int kelasId,
      required final String judul,
      required final String deskripsi,
      required final String deadline,
      required final String jenis,
      @JsonKey(name: 'file_soal') required final String fileSoal,
      final double? nilai,
      @JsonKey(name: 'komentar_dosen') final String? komentarDosen,
      @JsonKey(name: 'file_tugas') final String? fileTugas,
      final String? catatan}) = _$TugasModelImpl;

  factory _TugasModel.fromJson(Map<String, dynamic> json) =
      _$TugasModelImpl.fromJson;

  @override
  @JsonKey(name: 'tugas_id')
  int get tugasId;
  @override
  @JsonKey(name: 'kelas_id')
  int get kelasId;
  @override
  String get judul;
  @override
  String get deskripsi;
  @override
  String get deadline;
  @override
  String get jenis;
  @override
  @JsonKey(name: 'file_soal')
  String get fileSoal;
  @override
  double? get nilai;
  @override
  @JsonKey(name: 'komentar_dosen')
  String? get komentarDosen;
  @override
  @JsonKey(name: 'file_tugas')
  String? get fileTugas;
  @override
  String? get catatan;
  @override
  @JsonKey(ignore: true)
  _$$TugasModelImplCopyWith<_$TugasModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
