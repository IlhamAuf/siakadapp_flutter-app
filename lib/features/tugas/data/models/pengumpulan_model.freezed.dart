// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pengumpulan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PengumpulanModel _$PengumpulanModelFromJson(Map<String, dynamic> json) {
  return _PengumpulanModel.fromJson(json);
}

/// @nodoc
mixin _$PengumpulanModel {
  @JsonKey(name: 'pengumpulan_id')
  int get pengumpulanId => throw _privateConstructorUsedError;
  @JsonKey(name: 'tugas_id')
  int get tugasId => throw _privateConstructorUsedError;
  @JsonKey(name: 'mahasiswa_id')
  int get mahasiswaId => throw _privateConstructorUsedError;
  @JsonKey(name: 'nama_mahasiswa')
  String get namaMahasiswa => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_tugas')
  String get fileTugas => throw _privateConstructorUsedError;
  String get catatan => throw _privateConstructorUsedError;
  double? get nilai => throw _privateConstructorUsedError;
  @JsonKey(name: 'komentar_dosen')
  String? get komentarDosen => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal_pengumpulan')
  String get tanggalPengumpulan => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PengumpulanModelCopyWith<PengumpulanModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PengumpulanModelCopyWith<$Res> {
  factory $PengumpulanModelCopyWith(
          PengumpulanModel value, $Res Function(PengumpulanModel) then) =
      _$PengumpulanModelCopyWithImpl<$Res, PengumpulanModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'pengumpulan_id') int pengumpulanId,
      @JsonKey(name: 'tugas_id') int tugasId,
      @JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      @JsonKey(name: 'file_tugas') String fileTugas,
      String catatan,
      double? nilai,
      @JsonKey(name: 'komentar_dosen') String? komentarDosen,
      @JsonKey(name: 'tanggal_pengumpulan') String tanggalPengumpulan,
      String status});
}

/// @nodoc
class _$PengumpulanModelCopyWithImpl<$Res, $Val extends PengumpulanModel>
    implements $PengumpulanModelCopyWith<$Res> {
  _$PengumpulanModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pengumpulanId = null,
    Object? tugasId = null,
    Object? mahasiswaId = null,
    Object? namaMahasiswa = null,
    Object? fileTugas = null,
    Object? catatan = null,
    Object? nilai = freezed,
    Object? komentarDosen = freezed,
    Object? tanggalPengumpulan = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      pengumpulanId: null == pengumpulanId
          ? _value.pengumpulanId
          : pengumpulanId // ignore: cast_nullable_to_non_nullable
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
      fileTugas: null == fileTugas
          ? _value.fileTugas
          : fileTugas // ignore: cast_nullable_to_non_nullable
              as String,
      catatan: null == catatan
          ? _value.catatan
          : catatan // ignore: cast_nullable_to_non_nullable
              as String,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as double?,
      komentarDosen: freezed == komentarDosen
          ? _value.komentarDosen
          : komentarDosen // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggalPengumpulan: null == tanggalPengumpulan
          ? _value.tanggalPengumpulan
          : tanggalPengumpulan // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PengumpulanModelImplCopyWith<$Res>
    implements $PengumpulanModelCopyWith<$Res> {
  factory _$$PengumpulanModelImplCopyWith(_$PengumpulanModelImpl value,
          $Res Function(_$PengumpulanModelImpl) then) =
      __$$PengumpulanModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pengumpulan_id') int pengumpulanId,
      @JsonKey(name: 'tugas_id') int tugasId,
      @JsonKey(name: 'mahasiswa_id') int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') String namaMahasiswa,
      @JsonKey(name: 'file_tugas') String fileTugas,
      String catatan,
      double? nilai,
      @JsonKey(name: 'komentar_dosen') String? komentarDosen,
      @JsonKey(name: 'tanggal_pengumpulan') String tanggalPengumpulan,
      String status});
}

/// @nodoc
class __$$PengumpulanModelImplCopyWithImpl<$Res>
    extends _$PengumpulanModelCopyWithImpl<$Res, _$PengumpulanModelImpl>
    implements _$$PengumpulanModelImplCopyWith<$Res> {
  __$$PengumpulanModelImplCopyWithImpl(_$PengumpulanModelImpl _value,
      $Res Function(_$PengumpulanModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pengumpulanId = null,
    Object? tugasId = null,
    Object? mahasiswaId = null,
    Object? namaMahasiswa = null,
    Object? fileTugas = null,
    Object? catatan = null,
    Object? nilai = freezed,
    Object? komentarDosen = freezed,
    Object? tanggalPengumpulan = null,
    Object? status = null,
  }) {
    return _then(_$PengumpulanModelImpl(
      pengumpulanId: null == pengumpulanId
          ? _value.pengumpulanId
          : pengumpulanId // ignore: cast_nullable_to_non_nullable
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
      fileTugas: null == fileTugas
          ? _value.fileTugas
          : fileTugas // ignore: cast_nullable_to_non_nullable
              as String,
      catatan: null == catatan
          ? _value.catatan
          : catatan // ignore: cast_nullable_to_non_nullable
              as String,
      nilai: freezed == nilai
          ? _value.nilai
          : nilai // ignore: cast_nullable_to_non_nullable
              as double?,
      komentarDosen: freezed == komentarDosen
          ? _value.komentarDosen
          : komentarDosen // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggalPengumpulan: null == tanggalPengumpulan
          ? _value.tanggalPengumpulan
          : tanggalPengumpulan // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PengumpulanModelImpl implements _PengumpulanModel {
  const _$PengumpulanModelImpl(
      {@JsonKey(name: 'pengumpulan_id') required this.pengumpulanId,
      @JsonKey(name: 'tugas_id') required this.tugasId,
      @JsonKey(name: 'mahasiswa_id') required this.mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') required this.namaMahasiswa,
      @JsonKey(name: 'file_tugas') required this.fileTugas,
      required this.catatan,
      this.nilai,
      @JsonKey(name: 'komentar_dosen') this.komentarDosen,
      @JsonKey(name: 'tanggal_pengumpulan') required this.tanggalPengumpulan,
      required this.status});

  factory _$PengumpulanModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PengumpulanModelImplFromJson(json);

  @override
  @JsonKey(name: 'pengumpulan_id')
  final int pengumpulanId;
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
  @JsonKey(name: 'file_tugas')
  final String fileTugas;
  @override
  final String catatan;
  @override
  final double? nilai;
  @override
  @JsonKey(name: 'komentar_dosen')
  final String? komentarDosen;
  @override
  @JsonKey(name: 'tanggal_pengumpulan')
  final String tanggalPengumpulan;
  @override
  final String status;

  @override
  String toString() {
    return 'PengumpulanModel(pengumpulanId: $pengumpulanId, tugasId: $tugasId, mahasiswaId: $mahasiswaId, namaMahasiswa: $namaMahasiswa, fileTugas: $fileTugas, catatan: $catatan, nilai: $nilai, komentarDosen: $komentarDosen, tanggalPengumpulan: $tanggalPengumpulan, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PengumpulanModelImpl &&
            (identical(other.pengumpulanId, pengumpulanId) ||
                other.pengumpulanId == pengumpulanId) &&
            (identical(other.tugasId, tugasId) || other.tugasId == tugasId) &&
            (identical(other.mahasiswaId, mahasiswaId) ||
                other.mahasiswaId == mahasiswaId) &&
            (identical(other.namaMahasiswa, namaMahasiswa) ||
                other.namaMahasiswa == namaMahasiswa) &&
            (identical(other.fileTugas, fileTugas) ||
                other.fileTugas == fileTugas) &&
            (identical(other.catatan, catatan) || other.catatan == catatan) &&
            (identical(other.nilai, nilai) || other.nilai == nilai) &&
            (identical(other.komentarDosen, komentarDosen) ||
                other.komentarDosen == komentarDosen) &&
            (identical(other.tanggalPengumpulan, tanggalPengumpulan) ||
                other.tanggalPengumpulan == tanggalPengumpulan) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pengumpulanId,
      tugasId,
      mahasiswaId,
      namaMahasiswa,
      fileTugas,
      catatan,
      nilai,
      komentarDosen,
      tanggalPengumpulan,
      status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PengumpulanModelImplCopyWith<_$PengumpulanModelImpl> get copyWith =>
      __$$PengumpulanModelImplCopyWithImpl<_$PengumpulanModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PengumpulanModelImplToJson(
      this,
    );
  }
}

abstract class _PengumpulanModel implements PengumpulanModel {
  const factory _PengumpulanModel(
      {@JsonKey(name: 'pengumpulan_id') required final int pengumpulanId,
      @JsonKey(name: 'tugas_id') required final int tugasId,
      @JsonKey(name: 'mahasiswa_id') required final int mahasiswaId,
      @JsonKey(name: 'nama_mahasiswa') required final String namaMahasiswa,
      @JsonKey(name: 'file_tugas') required final String fileTugas,
      required final String catatan,
      final double? nilai,
      @JsonKey(name: 'komentar_dosen') final String? komentarDosen,
      @JsonKey(name: 'tanggal_pengumpulan')
      required final String tanggalPengumpulan,
      required final String status}) = _$PengumpulanModelImpl;

  factory _PengumpulanModel.fromJson(Map<String, dynamic> json) =
      _$PengumpulanModelImpl.fromJson;

  @override
  @JsonKey(name: 'pengumpulan_id')
  int get pengumpulanId;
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
  @JsonKey(name: 'file_tugas')
  String get fileTugas;
  @override
  String get catatan;
  @override
  double? get nilai;
  @override
  @JsonKey(name: 'komentar_dosen')
  String? get komentarDosen;
  @override
  @JsonKey(name: 'tanggal_pengumpulan')
  String get tanggalPengumpulan;
  @override
  String get status;
  @override
  @JsonKey(ignore: true)
  _$$PengumpulanModelImplCopyWith<_$PengumpulanModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
