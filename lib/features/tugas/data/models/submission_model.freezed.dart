// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submission_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubmissionModel _$SubmissionModelFromJson(Map<String, dynamic> json) {
  return _SubmissionModel.fromJson(json);
}

/// @nodoc
mixin _$SubmissionModel {
  @JsonKey(name: 'submission_id')
  int get submissionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'tugas_id')
  int get tugasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'mahasiswa_id')
  int get mahasiswaId => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_mahasiswa')
  String get namaMahasiswa => throw _privateConstructorUsedError;
  @JsonKey(name: 'nim')
  String get nim => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_tugas')
  String get fileTugas => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal_pengumpulan')
  String get tanggalPengumpulan => throw _privateConstructorUsedError;
  double? get nilai => throw _privateConstructorUsedError;
  @JsonKey(name: 'komentar_dosen')
  String? get komentarDosen => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_penilaian')
  String get statusPenilaian => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubmissionModelCopyWith<SubmissionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmissionModelCopyWith<$Res> {
  factory $SubmissionModelCopyWith(
          SubmissionModel value, $Res Function(SubmissionModel) then) =
      _$SubmissionModelCopyWithImpl<$Res, SubmissionModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'submission_id') int submissionId,
      @JsonKey(name: 'tugas_id') int tugasId,
      @JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      @JsonKey(name: 'nim') String nim,
      @JsonKey(name: 'file_tugas') String fileTugas,
      @JsonKey(name: 'tanggal_pengumpulan') String tanggalPengumpulan,
      double? nilai,
      @JsonKey(name: 'komentar_dosen') String? komentarDosen,
      @JsonKey(name: 'status_penilaian') String statusPenilaian});
}

/// @nodoc
class _$SubmissionModelCopyWithImpl<$Res, $Val extends SubmissionModel>
    implements $SubmissionModelCopyWith<$Res> {
  _$SubmissionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submissionId = null,
    Object? tugasId = null,
    Object? mahasiswaId = null,
    Object? namaMahasiswa = null,
    Object? nim = null,
    Object? fileTugas = null,
    Object? tanggalPengumpulan = null,
    Object? nilai = freezed,
    Object? komentarDosen = freezed,
    Object? statusPenilaian = null,
  }) {
    return _then(_value.copyWith(
      submissionId: null == submissionId
          ? _value.submissionId
          : submissionId // ignore: cast_nullable_to_non_nullable
              as int,
      tugasId: null == tugasId
          ? _value.tugasId
          : tugasId // ignore: cast_nullable_to_non_nullable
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
      fileTugas: null == fileTugas
          ? _value.fileTugas
          : fileTugas // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalPengumpulan: null == tanggalPengumpulan
          ? _value.tanggalPengumpulan
          : tanggalPengumpulan // ignore: cast_nullable_to_non_nullable
              as String,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as double?,
      komentarDosen: freezed == komentarDosen
          ? _value.komentarDosen
          : komentarDosen // ignore: cast_nullable_to_non_nullable
              as String?,
      statusPenilaian: null == statusPenilaian
          ? _value.statusPenilaian
          : statusPenilaian // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubmissionModelImplCopyWith<$Res>
    implements $SubmissionModelCopyWith<$Res> {
  factory _$$SubmissionModelImplCopyWith(_$SubmissionModelImpl value,
          $Res Function(_$SubmissionModelImpl) then) =
      __$$SubmissionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'submission_id') int submissionId,
      @JsonKey(name: 'tugas_id') int tugasId,
      @JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      @JsonKey(name: 'nim') String nim,
      @JsonKey(name: 'file_tugas') String fileTugas,
      @JsonKey(name: 'tanggal_pengumpulan') String tanggalPengumpulan,
      double? nilai,
      @JsonKey(name: 'komentar_dosen') String? komentarDosen,
      @JsonKey(name: 'status_penilaian') String statusPenilaian});
}

/// @nodoc
class __$$SubmissionModelImplCopyWithImpl<$Res>
    extends _$SubmissionModelCopyWithImpl<$Res, _$SubmissionModelImpl>
    implements _$$SubmissionModelImplCopyWith<$Res> {
  __$$SubmissionModelImplCopyWithImpl(
      _$SubmissionModelImpl _value, $Res Function(_$SubmissionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submissionId = null,
    Object? tugasId = null,
    Object? mahasiswaId = null,
    Object? namaMahasiswa = null,
    Object? nim = null,
    Object? fileTugas = null,
    Object? tanggalPengumpulan = null,
    Object? nilai = freezed,
    Object? komentarDosen = freezed,
    Object? statusPenilaian = null,
  }) {
    return _then(_$SubmissionModelImpl(
      submissionId: null == submissionId
          ? _value.submissionId
          : submissionId // ignore: cast_nullable_to_non_nullable
              as int,
      tugasId: null == tugasId
          ? _value.tugasId
          : tugasId // ignore: cast_nullable_to_non_nullable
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
      fileTugas: null == fileTugas
          ? _value.fileTugas
          : fileTugas // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalPengumpulan: null == tanggalPengumpulan
          ? _value.tanggalPengumpulan
          : tanggalPengumpulan // ignore: cast_nullable_to_non_nullable
              as String,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as double?,
      komentarDosen: freezed == komentarDosen
          ? _value.komentarDosen
          : komentarDosen // ignore: cast_nullable_to_non_nullable
              as String?,
      statusPenilaian: null == statusPenilaian
          ? _value.statusPenilaian
          : statusPenilaian // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmissionModelImpl implements _SubmissionModel {
  const _$SubmissionModelImpl(
      {@JsonKey(name: 'submission_id') required this.submissionId,
      @JsonKey(name: 'tugas_id') required this.tugasId,
      @JsonKey(name: 'mahasiswa_id') required this.mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') required this.namaMahasiswa,
      @JsonKey(name: 'nim') required this.nim,
      @JsonKey(name: 'file_tugas') required this.fileTugas,
      @JsonKey(name: 'tanggal_pengumpulan') required this.tanggalPengumpulan,
      this.nilai,
      @JsonKey(name: 'komentar_dosen') this.komentarDosen,
      @JsonKey(name: 'status_penilaian') required this.statusPenilaian});

  factory _$SubmissionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmissionModelImplFromJson(json);

  @override
  @JsonKey(name: 'submission_id')
  final int submissionId;
  @override
  @JsonKey(name: 'tugas_id')
  final int tugasId;
  @override
  @JsonKey(name: 'mahasiswa_id')
  final int mahasiswaId;
  @override
  @JsonKey(name: 'nama_mahasiswa')
  final String namaMahasiswa;
  @override
  @JsonKey(name: 'nim')
  final String nim;
  @override
  @JsonKey(name: 'file_tugas')
  final String fileTugas;
  @override
  @JsonKey(name: 'tanggal_pengumpulan')
  final String tanggalPengumpulan;
  @override
  final double? nilai;
  @override
  @JsonKey(name: 'komentar_dosen')
  final String? komentarDosen;
  @override
  @JsonKey(name: 'status_penilaian')
  final String statusPenilaian;

  @override
  String toString() {
    return 'SubmissionModel(submissionId: $submissionId, tugasId: $tugasId, mahasiswaId: $mahasiswaId, namaMahasiswa: $namaMahasiswa, nim: $nim, fileTugas: $fileTugas, tanggalPengumpulan: $tanggalPengumpulan, nilai: $nilai, komentarDosen: $komentarDosen, statusPenilaian: $statusPenilaian)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmissionModelImpl &&
            (identical(other.submissionId, submissionId) ||
                other.submissionId == submissionId) &&
            (identical(other.tugasId, tugasId) || other.tugasId == tugasId) &&
            (identical(other.mahasiswaId, mahasiswaId) ||
                other.mahasiswaId == mahasiswaId) &&
            (identical(other.namaMahasiswa, namaMahasiswa) ||
                other.namaMahasiswa == namaMahasiswa) &&
            (identical(other.nim, nim) || other.nim == nim) &&
            (identical(other.fileTugas, fileTugas) ||
                other.fileTugas == fileTugas) &&
            (identical(other.tanggalPengumpulan, tanggalPengumpulan) ||
                other.tanggalPengumpulan == tanggalPengumpulan) &&
            (identical(other.nilai, nilai) || other.nilai == nilai) &&
            (identical(other.komentarDosen, komentarDosen) ||
                other.komentarDosen == komentarDosen) &&
            (identical(other.statusPenilaian, statusPenilaian) ||
                other.statusPenilaian == statusPenilaian));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      submissionId,
      tugasId,
      mahasiswaId,
      namaMahasiswa,
      nim,
      fileTugas,
      tanggalPengumpulan,
      nilai,
      komentarDosen,
      statusPenilaian);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmissionModelImplCopyWith<_$SubmissionModelImpl> get copyWith =>
      __$$SubmissionModelImplCopyWithImpl<_$SubmissionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmissionModelImplToJson(
      this,
    );
  }
}

abstract class _SubmissionModel implements SubmissionModel {
  const factory _SubmissionModel(
      {@JsonKey(name: 'submission_id') required final int submissionId,
      @JsonKey(name: 'tugas_id') required final int tugasId,
      @JsonKey(name: 'mahasiswa_id') required final int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') required final String namaMahasiswa,
      @JsonKey(name: 'nim') required final String nim,
      @JsonKey(name: 'file_tugas') required final String fileTugas,
      @JsonKey(name: 'tanggal_pengumpulan')
      required final String tanggalPengumpulan,
      final double? nilai,
      @JsonKey(name: 'komentar_dosen') final String? komentarDosen,
      @JsonKey(name: 'status_penilaian')
      required final String statusPenilaian}) = _$SubmissionModelImpl;

  factory _SubmissionModel.fromJson(Map<String, dynamic> json) =
      _$SubmissionModelImpl.fromJson;

  @override
  @JsonKey(name: 'submission_id')
  int get submissionId;
  @override
  @JsonKey(name: 'tugas_id')
  int get tugasId;
  @override
  @JsonKey(name: 'mahasiswa_id')
  int get mahasiswaId;
  @override
  @JsonKey(name: 'nama_mahasiswa')
  String get namaMahasiswa;
  @override
  @JsonKey(name: 'nim')
  String get nim;
  @override
  @JsonKey(name: 'file_tugas')
  String get fileTugas;
  @override
  @JsonKey(name: 'tanggal_pengumpulan')
  String get tanggalPengumpulan;
  @override
  double? get nilai;
  @override
  @JsonKey(name: 'komentar_dosen')
  String? get komentarDosen;
  @override
  @JsonKey(name: 'status_penilaian')
  String get statusPenilaian;
  @override
  @JsonKey(ignore: true)
  _$$SubmissionModelImplCopyWith<_$SubmissionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
