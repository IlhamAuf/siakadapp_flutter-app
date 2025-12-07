// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tagihan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TagihanModel _$TagihanModelFromJson(Map<String, dynamic> json) {
  return _TagihanModel.fromJson(json);
}

/// @nodoc
mixin _$TagihanModel {
  @JsonKey(name: 'tagihan_id')
  int get tagihanId => throw _privateConstructorUsedError;
  @JsonKey(name: 'mahasiswa_id')
  int? get mahasiswaId => throw _privateConstructorUsedError;
  @JsonKey(name: 'tahun_akademik_id')
  int get tahunAkademikId => throw _privateConstructorUsedError;
  @JsonKey(name: 'jumlah_tagihan')
  double get jumlah => throw _privateConstructorUsedError;
  String get deskripsi => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_pembayaran')
  String get statusBayar => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal_jatuh_tempo')
  String get tanggalJatuhTempo => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal_bayar')
  String? get tanggalBayar => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal_terbit')
  String? get tanggalTerbit => throw _privateConstructorUsedError;
  MahasiswaModel? get mahasiswa => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TagihanModelCopyWith<TagihanModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagihanModelCopyWith<$Res> {
  factory $TagihanModelCopyWith(
          TagihanModel value, $Res Function(TagihanModel) then) =
      _$TagihanModelCopyWithImpl<$Res, TagihanModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'tagihan_id') int tagihanId,
      @JsonKey(name: 'mahasiswa_id') int? mahasiswaId,
      @JsonKey(name: 'tahun_akademik_id') int tahunAkademikId,
      @JsonKey(name: 'jumlah_tagihan') double jumlah,
      String deskripsi,
      @JsonKey(name: 'status_pembayaran') String statusBayar,
      @JsonKey(name: 'tanggal_jatuh_tempo') String tanggalJatuhTempo,
      @JsonKey(name: 'tanggal_bayar') String? tanggalBayar,
      @JsonKey(name: 'tanggal_terbit') String? tanggalTerbit,
      MahasiswaModel? mahasiswa});

  $MahasiswaModelCopyWith<$Res>? get mahasiswa;
}

/// @nodoc
class _$TagihanModelCopyWithImpl<$Res, $Val extends TagihanModel>
    implements $TagihanModelCopyWith<$Res> {
  _$TagihanModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tagihanId = null,
    Object? mahasiswaId = freezed,
    Object? tahunAkademikId = null,
    Object? jumlah = null,
    Object? deskripsi = null,
    Object? statusBayar = null,
    Object? tanggalJatuhTempo = null,
    Object? tanggalBayar = freezed,
    Object? tanggalTerbit = freezed,
    Object? mahasiswa = freezed,
  }) {
    return _then(_value.copyWith(
      tagihanId: null == tagihanId
          ? _value.tagihanId
          : tagihanId // ignore: cast_nullable_to_non_nullable
              as int,
      mahasiswaId: freezed == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int?,
      tahunAkademikId: null == tahunAkademikId
          ? _value.tahunAkademikId
          : tahunAkademikId // ignore: cast_nullable_to_non_nullable
              as int,
      jumlah: null == jumlah
          ? _value.jumlah
          : jumlah // ignore: cast_nullable_to_non_nullable
              as double,
      deskripsi: null == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String,
      statusBayar: null == statusBayar
          ? _value.statusBayar
          : statusBayar // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalJatuhTempo: null == tanggalJatuhTempo
          ? _value.tanggalJatuhTempo
          : tanggalJatuhTempo // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalBayar: freezed == tanggalBayar
          ? _value.tanggalBayar
          : tanggalBayar // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggalTerbit: freezed == tanggalTerbit
          ? _value.tanggalTerbit
          : tanggalTerbit // ignore: cast_nullable_to_non_nullable
              as String?,
      mahasiswa: freezed == mahasiswa
          ? _value.mahasiswa
          : mahasiswa // ignore: cast_nullable_to_non_nullable
              as MahasiswaModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MahasiswaModelCopyWith<$Res>? get mahasiswa {
    if (_value.mahasiswa == null) {
      return null;
    }

    return $MahasiswaModelCopyWith<$Res>(_value.mahasiswa!, (value) {
      return _then(_value.copyWith(mahasiswa: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TagihanModelImplCopyWith<$Res>
    implements $TagihanModelCopyWith<$Res> {
  factory _$$TagihanModelImplCopyWith(
          _$TagihanModelImpl value, $Res Function(_$TagihanModelImpl) then) =
      __$$TagihanModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'tagihan_id') int tagihanId,
      @JsonKey(name: 'mahasiswa_id') int? mahasiswaId,
      @JsonKey(name: 'tahun_akademik_id') int tahunAkademikId,
      @JsonKey(name: 'jumlah_tagihan') double jumlah,
      String deskripsi,
      @JsonKey(name: 'status_pembayaran') String statusBayar,
      @JsonKey(name: 'tanggal_jatuh_tempo') String tanggalJatuhTempo,
      @JsonKey(name: 'tanggal_bayar') String? tanggalBayar,
      @JsonKey(name: 'tanggal_terbit') String? tanggalTerbit,
      MahasiswaModel? mahasiswa});

  @override
  $MahasiswaModelCopyWith<$Res>? get mahasiswa;
}

/// @nodoc
class __$$TagihanModelImplCopyWithImpl<$Res>
    extends _$TagihanModelCopyWithImpl<$Res, _$TagihanModelImpl>
    implements _$$TagihanModelImplCopyWith<$Res> {
  __$$TagihanModelImplCopyWithImpl(
      _$TagihanModelImpl _value, $Res Function(_$TagihanModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tagihanId = null,
    Object? mahasiswaId = freezed,
    Object? tahunAkademikId = null,
    Object? jumlah = null,
    Object? deskripsi = null,
    Object? statusBayar = null,
    Object? tanggalJatuhTempo = null,
    Object? tanggalBayar = freezed,
    Object? tanggalTerbit = freezed,
    Object? mahasiswa = freezed,
  }) {
    return _then(_$TagihanModelImpl(
      tagihanId: null == tagihanId
          ? _value.tagihanId
          : tagihanId // ignore: cast_nullable_to_non_nullable
              as int,
      mahasiswaId: freezed == mahasiswaId
          ? _value.mahasiswaId
          : mahasiswaId // ignore: cast_nullable_to_non_nullable
              as int?,
      tahunAkademikId: null == tahunAkademikId
          ? _value.tahunAkademikId
          : tahunAkademikId // ignore: cast_nullable_to_non_nullable
              as int,
      jumlah: null == jumlah
          ? _value.jumlah
          : jumlah // ignore: cast_nullable_to_non_nullable
              as double,
      deskripsi: null == deskripsi
          ? _value.deskripsi
          : deskripsi // ignore: cast_nullable_to_non_nullable
              as String,
      statusBayar: null == statusBayar
          ? _value.statusBayar
          : statusBayar // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalJatuhTempo: null == tanggalJatuhTempo
          ? _value.tanggalJatuhTempo
          : tanggalJatuhTempo // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalBayar: freezed == tanggalBayar
          ? _value.tanggalBayar
          : tanggalBayar // ignore: cast_nullable_to_non_nullable
              as String?,
      tanggalTerbit: freezed == tanggalTerbit
          ? _value.tanggalTerbit
          : tanggalTerbit // ignore: cast_nullable_to_non_nullable
              as String?,
      mahasiswa: freezed == mahasiswa
          ? _value.mahasiswa
          : mahasiswa // ignore: cast_nullable_to_non_nullable
              as MahasiswaModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TagihanModelImpl extends _TagihanModel {
  const _$TagihanModelImpl(
      {@JsonKey(name: 'tagihan_id') required this.tagihanId,
      @JsonKey(name: 'mahasiswa_id') this.mahasiswaId,
      @JsonKey(name: 'tahun_akademik_id') required this.tahunAkademikId,
      @JsonKey(name: 'jumlah_tagihan') required this.jumlah,
      required this.deskripsi,
      @JsonKey(name: 'status_pembayaran') required this.statusBayar,
      @JsonKey(name: 'tanggal_jatuh_tempo') required this.tanggalJatuhTempo,
      @JsonKey(name: 'tanggal_bayar') this.tanggalBayar,
      @JsonKey(name: 'tanggal_terbit') this.tanggalTerbit,
      this.mahasiswa})
      : super._();

  factory _$TagihanModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagihanModelImplFromJson(json);

  @override
  @JsonKey(name: 'tagihan_id')
  final int tagihanId;
  @override
  @JsonKey(name: 'mahasiswa_id')
  final int? mahasiswaId;
  @override
  @JsonKey(name: 'tahun_akademik_id')
  final int tahunAkademikId;
  @override
  @JsonKey(name: 'jumlah_tagihan')
  final double jumlah;
  @override
  final String deskripsi;
  @override
  @JsonKey(name: 'status_pembayaran')
  final String statusBayar;
  @override
  @JsonKey(name: 'tanggal_jatuh_tempo')
  final String tanggalJatuhTempo;
  @override
  @JsonKey(name: 'tanggal_bayar')
  final String? tanggalBayar;
  @override
  @JsonKey(name: 'tanggal_terbit')
  final String? tanggalTerbit;
  @override
  final MahasiswaModel? mahasiswa;

  @override
  String toString() {
    return 'TagihanModel(tagihanId: $tagihanId, mahasiswaId: $mahasiswaId, tahunAkademikId: $tahunAkademikId, jumlah: $jumlah, deskripsi: $deskripsi, statusBayar: $statusBayar, tanggalJatuhTempo: $tanggalJatuhTempo, tanggalBayar: $tanggalBayar, tanggalTerbit: $tanggalTerbit, mahasiswa: $mahasiswa)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagihanModelImpl &&
            (identical(other.tagihanId, tagihanId) ||
                other.tagihanId == tagihanId) &&
            (identical(other.mahasiswaId, mahasiswaId) ||
                other.mahasiswaId == mahasiswaId) &&
            (identical(other.tahunAkademikId, tahunAkademikId) ||
                other.tahunAkademikId == tahunAkademikId) &&
            (identical(other.jumlah, jumlah) || other.jumlah == jumlah) &&
            (identical(other.deskripsi, deskripsi) ||
                other.deskripsi == deskripsi) &&
            (identical(other.statusBayar, statusBayar) ||
                other.statusBayar == statusBayar) &&
            (identical(other.tanggalJatuhTempo, tanggalJatuhTempo) ||
                other.tanggalJatuhTempo == tanggalJatuhTempo) &&
            (identical(other.tanggalBayar, tanggalBayar) ||
                other.tanggalBayar == tanggalBayar) &&
            (identical(other.tanggalTerbit, tanggalTerbit) ||
                other.tanggalTerbit == tanggalTerbit) &&
            (identical(other.mahasiswa, mahasiswa) ||
                other.mahasiswa == mahasiswa));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      tagihanId,
      mahasiswaId,
      tahunAkademikId,
      jumlah,
      deskripsi,
      statusBayar,
      tanggalJatuhTempo,
      tanggalBayar,
      tanggalTerbit,
      mahasiswa);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TagihanModelImplCopyWith<_$TagihanModelImpl> get copyWith =>
      __$$TagihanModelImplCopyWithImpl<_$TagihanModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagihanModelImplToJson(
      this,
    );
  }
}

abstract class _TagihanModel extends TagihanModel {
  const factory _TagihanModel(
      {@JsonKey(name: 'tagihan_id') required final int tagihanId,
      @JsonKey(name: 'mahasiswa_id') final int? mahasiswaId,
      @JsonKey(name: 'tahun_akademik_id') required final int tahunAkademikId,
      @JsonKey(name: 'jumlah_tagihan') required final double jumlah,
      required final String deskripsi,
      @JsonKey(name: 'status_pembayaran') required final String statusBayar,
      @JsonKey(name: 'tanggal_jatuh_tempo')
      required final String tanggalJatuhTempo,
      @JsonKey(name: 'tanggal_bayar') final String? tanggalBayar,
      @JsonKey(name: 'tanggal_terbit') final String? tanggalTerbit,
      final MahasiswaModel? mahasiswa}) = _$TagihanModelImpl;
  const _TagihanModel._() : super._();

  factory _TagihanModel.fromJson(Map<String, dynamic> json) =
      _$TagihanModelImpl.fromJson;

  @override
  @JsonKey(name: 'tagihan_id')
  int get tagihanId;
  @override
  @JsonKey(name: 'mahasiswa_id')
  int? get mahasiswaId;
  @override
  @JsonKey(name: 'tahun_akademik_id')
  int get tahunAkademikId;
  @override
  @JsonKey(name: 'jumlah_tagihan')
  double get jumlah;
  @override
  String get deskripsi;
  @override
  @JsonKey(name: 'status_pembayaran')
  String get statusBayar;
  @override
  @JsonKey(name: 'tanggal_jatuh_tempo')
  String get tanggalJatuhTempo;
  @override
  @JsonKey(name: 'tanggal_bayar')
  String? get tanggalBayar;
  @override
  @JsonKey(name: 'tanggal_terbit')
  String? get tanggalTerbit;
  @override
  MahasiswaModel? get mahasiswa;
  @override
  @JsonKey(ignore: true)
  _$$TagihanModelImplCopyWith<_$TagihanModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PembayaranHistoryModel _$PembayaranHistoryModelFromJson(
    Map<String, dynamic> json) {
  return _PembayaranHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$PembayaranHistoryModel {
  @JsonKey(name: 'pembayaran_id')
  int get pembayaranId => throw _privateConstructorUsedError;
  @JsonKey(name: 'tagihan_id')
  int get tagihanId => throw _privateConstructorUsedError;
  @JsonKey(name: 'jumlah_bayar')
  double get jumlahBayar => throw _privateConstructorUsedError;
  @JsonKey(name: 'metode_bayar')
  String get metodeBayar => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal_bayar')
  String get tanggalBayar => throw _privateConstructorUsedError;
  @JsonKey(name: 'bukti_url')
  String? get buktiUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PembayaranHistoryModelCopyWith<PembayaranHistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PembayaranHistoryModelCopyWith<$Res> {
  factory $PembayaranHistoryModelCopyWith(PembayaranHistoryModel value,
          $Res Function(PembayaranHistoryModel) then) =
      _$PembayaranHistoryModelCopyWithImpl<$Res, PembayaranHistoryModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'pembayaran_id') int pembayaranId,
      @JsonKey(name: 'tagihan_id') int tagihanId,
      @JsonKey(name: 'jumlah_bayar') double jumlahBayar,
      @JsonKey(name: 'metode_bayar') String metodeBayar,
      @JsonKey(name: 'tanggal_bayar') String tanggalBayar,
      @JsonKey(name: 'bukti_url') String? buktiUrl});
}

/// @nodoc
class _$PembayaranHistoryModelCopyWithImpl<$Res,
        $Val extends PembayaranHistoryModel>
    implements $PembayaranHistoryModelCopyWith<$Res> {
  _$PembayaranHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pembayaranId = null,
    Object? tagihanId = null,
    Object? jumlahBayar = null,
    Object? metodeBayar = null,
    Object? tanggalBayar = null,
    Object? buktiUrl = freezed,
  }) {
    return _then(_value.copyWith(
      pembayaranId: null == pembayaranId
          ? _value.pembayaranId
          : pembayaranId // ignore: cast_nullable_to_non_nullable
              as int,
      tagihanId: null == tagihanId
          ? _value.tagihanId
          : tagihanId // ignore: cast_nullable_to_non_nullable
              as int,
      jumlahBayar: null == jumlahBayar
          ? _value.jumlahBayar
          : jumlahBayar // ignore: cast_nullable_to_non_nullable
              as double,
      metodeBayar: null == metodeBayar
          ? _value.metodeBayar
          : metodeBayar // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalBayar: null == tanggalBayar
          ? _value.tanggalBayar
          : tanggalBayar // ignore: cast_nullable_to_non_nullable
              as String,
      buktiUrl: freezed == buktiUrl
          ? _value.buktiUrl
          : buktiUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PembayaranHistoryModelImplCopyWith<$Res>
    implements $PembayaranHistoryModelCopyWith<$Res> {
  factory _$$PembayaranHistoryModelImplCopyWith(
          _$PembayaranHistoryModelImpl value,
          $Res Function(_$PembayaranHistoryModelImpl) then) =
      __$$PembayaranHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pembayaran_id') int pembayaranId,
      @JsonKey(name: 'tagihan_id') int tagihanId,
      @JsonKey(name: 'jumlah_bayar') double jumlahBayar,
      @JsonKey(name: 'metode_bayar') String metodeBayar,
      @JsonKey(name: 'tanggal_bayar') String tanggalBayar,
      @JsonKey(name: 'bukti_url') String? buktiUrl});
}

/// @nodoc
class __$$PembayaranHistoryModelImplCopyWithImpl<$Res>
    extends _$PembayaranHistoryModelCopyWithImpl<$Res,
        _$PembayaranHistoryModelImpl>
    implements _$$PembayaranHistoryModelImplCopyWith<$Res> {
  __$$PembayaranHistoryModelImplCopyWithImpl(
      _$PembayaranHistoryModelImpl _value,
      $Res Function(_$PembayaranHistoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pembayaranId = null,
    Object? tagihanId = null,
    Object? jumlahBayar = null,
    Object? metodeBayar = null,
    Object? tanggalBayar = null,
    Object? buktiUrl = freezed,
  }) {
    return _then(_$PembayaranHistoryModelImpl(
      pembayaranId: null == pembayaranId
          ? _value.pembayaranId
          : pembayaranId // ignore: cast_nullable_to_non_nullable
              as int,
      tagihanId: null == tagihanId
          ? _value.tagihanId
          : tagihanId // ignore: cast_nullable_to_non_nullable
              as int,
      jumlahBayar: null == jumlahBayar
          ? _value.jumlahBayar
          : jumlahBayar // ignore: cast_nullable_to_non_nullable
              as double,
      metodeBayar: null == metodeBayar
          ? _value.metodeBayar
          : metodeBayar // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalBayar: null == tanggalBayar
          ? _value.tanggalBayar
          : tanggalBayar // ignore: cast_nullable_to_non_nullable
              as String,
      buktiUrl: freezed == buktiUrl
          ? _value.buktiUrl
          : buktiUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PembayaranHistoryModelImpl extends _PembayaranHistoryModel {
  const _$PembayaranHistoryModelImpl(
      {@JsonKey(name: 'pembayaran_id') required this.pembayaranId,
      @JsonKey(name: 'tagihan_id') required this.tagihanId,
      @JsonKey(name: 'jumlah_bayar') required this.jumlahBayar,
      @JsonKey(name: 'metode_bayar') required this.metodeBayar,
      @JsonKey(name: 'tanggal_bayar') required this.tanggalBayar,
      @JsonKey(name: 'bukti_url') this.buktiUrl})
      : super._();

  factory _$PembayaranHistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PembayaranHistoryModelImplFromJson(json);

  @override
  @JsonKey(name: 'pembayaran_id')
  final int pembayaranId;
  @override
  @JsonKey(name: 'tagihan_id')
  final int tagihanId;
  @override
  @JsonKey(name: 'jumlah_bayar')
  final double jumlahBayar;
  @override
  @JsonKey(name: 'metode_bayar')
  final String metodeBayar;
  @override
  @JsonKey(name: 'tanggal_bayar')
  final String tanggalBayar;
  @override
  @JsonKey(name: 'bukti_url')
  final String? buktiUrl;

  @override
  String toString() {
    return 'PembayaranHistoryModel(pembayaranId: $pembayaranId, tagihanId: $tagihanId, jumlahBayar: $jumlahBayar, metodeBayar: $metodeBayar, tanggalBayar: $tanggalBayar, buktiUrl: $buktiUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PembayaranHistoryModelImpl &&
            (identical(other.pembayaranId, pembayaranId) ||
                other.pembayaranId == pembayaranId) &&
            (identical(other.tagihanId, tagihanId) ||
                other.tagihanId == tagihanId) &&
            (identical(other.jumlahBayar, jumlahBayar) ||
                other.jumlahBayar == jumlahBayar) &&
            (identical(other.metodeBayar, metodeBayar) ||
                other.metodeBayar == metodeBayar) &&
            (identical(other.tanggalBayar, tanggalBayar) ||
                other.tanggalBayar == tanggalBayar) &&
            (identical(other.buktiUrl, buktiUrl) ||
                other.buktiUrl == buktiUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, pembayaranId, tagihanId,
      jumlahBayar, metodeBayar, tanggalBayar, buktiUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PembayaranHistoryModelImplCopyWith<_$PembayaranHistoryModelImpl>
      get copyWith => __$$PembayaranHistoryModelImplCopyWithImpl<
          _$PembayaranHistoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PembayaranHistoryModelImplToJson(
      this,
    );
  }
}

abstract class _PembayaranHistoryModel extends PembayaranHistoryModel {
  const factory _PembayaranHistoryModel(
          {@JsonKey(name: 'pembayaran_id') required final int pembayaranId,
          @JsonKey(name: 'tagihan_id') required final int tagihanId,
          @JsonKey(name: 'jumlah_bayar') required final double jumlahBayar,
          @JsonKey(name: 'metode_bayar') required final String metodeBayar,
          @JsonKey(name: 'tanggal_bayar') required final String tanggalBayar,
          @JsonKey(name: 'bukti_url') final String? buktiUrl}) =
      _$PembayaranHistoryModelImpl;
  const _PembayaranHistoryModel._() : super._();

  factory _PembayaranHistoryModel.fromJson(Map<String, dynamic> json) =
      _$PembayaranHistoryModelImpl.fromJson;

  @override
  @JsonKey(name: 'pembayaran_id')
  int get pembayaranId;
  @override
  @JsonKey(name: 'tagihan_id')
  int get tagihanId;
  @override
  @JsonKey(name: 'jumlah_bayar')
  double get jumlahBayar;
  @override
  @JsonKey(name: 'metode_bayar')
  String get metodeBayar;
  @override
  @JsonKey(name: 'tanggal_bayar')
  String get tanggalBayar;
  @override
  @JsonKey(name: 'bukti_url')
  String? get buktiUrl;
  @override
  @JsonKey(ignore: true)
  _$$PembayaranHistoryModelImplCopyWith<_$PembayaranHistoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TagihanResponse _$TagihanResponseFromJson(Map<String, dynamic> json) {
  return _TagihanResponse.fromJson(json);
}

/// @nodoc
mixin _$TagihanResponse {
  List<TagihanModel>? get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TagihanResponseCopyWith<TagihanResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagihanResponseCopyWith<$Res> {
  factory $TagihanResponseCopyWith(
          TagihanResponse value, $Res Function(TagihanResponse) then) =
      _$TagihanResponseCopyWithImpl<$Res, TagihanResponse>;
  @useResult
  $Res call({List<TagihanModel>? data, String message});
}

/// @nodoc
class _$TagihanResponseCopyWithImpl<$Res, $Val extends TagihanResponse>
    implements $TagihanResponseCopyWith<$Res> {
  _$TagihanResponseCopyWithImpl(this._value, this._then);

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
              as List<TagihanModel>?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TagihanResponseImplCopyWith<$Res>
    implements $TagihanResponseCopyWith<$Res> {
  factory _$$TagihanResponseImplCopyWith(_$TagihanResponseImpl value,
          $Res Function(_$TagihanResponseImpl) then) =
      __$$TagihanResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TagihanModel>? data, String message});
}

/// @nodoc
class __$$TagihanResponseImplCopyWithImpl<$Res>
    extends _$TagihanResponseCopyWithImpl<$Res, _$TagihanResponseImpl>
    implements _$$TagihanResponseImplCopyWith<$Res> {
  __$$TagihanResponseImplCopyWithImpl(
      _$TagihanResponseImpl _value, $Res Function(_$TagihanResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? message = null,
  }) {
    return _then(_$TagihanResponseImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TagihanModel>?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TagihanResponseImpl implements _TagihanResponse {
  const _$TagihanResponseImpl(
      {final List<TagihanModel>? data, required this.message})
      : _data = data;

  factory _$TagihanResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagihanResponseImplFromJson(json);

  final List<TagihanModel>? _data;
  @override
  List<TagihanModel>? get data {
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
    return 'TagihanResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagihanResponseImpl &&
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
  _$$TagihanResponseImplCopyWith<_$TagihanResponseImpl> get copyWith =>
      __$$TagihanResponseImplCopyWithImpl<_$TagihanResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagihanResponseImplToJson(
      this,
    );
  }
}

abstract class _TagihanResponse implements TagihanResponse {
  const factory _TagihanResponse(
      {final List<TagihanModel>? data,
      required final String message}) = _$TagihanResponseImpl;

  factory _TagihanResponse.fromJson(Map<String, dynamic> json) =
      _$TagihanResponseImpl.fromJson;

  @override
  List<TagihanModel>? get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$TagihanResponseImplCopyWith<_$TagihanResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PembayaranHistoryResponse _$PembayaranHistoryResponseFromJson(
    Map<String, dynamic> json) {
  return _PembayaranHistoryResponse.fromJson(json);
}

/// @nodoc
mixin _$PembayaranHistoryResponse {
  List<PembayaranHistoryModel>? get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PembayaranHistoryResponseCopyWith<PembayaranHistoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PembayaranHistoryResponseCopyWith<$Res> {
  factory $PembayaranHistoryResponseCopyWith(PembayaranHistoryResponse value,
          $Res Function(PembayaranHistoryResponse) then) =
      _$PembayaranHistoryResponseCopyWithImpl<$Res, PembayaranHistoryResponse>;
  @useResult
  $Res call({List<PembayaranHistoryModel>? data, String message});
}

/// @nodoc
class _$PembayaranHistoryResponseCopyWithImpl<$Res,
        $Val extends PembayaranHistoryResponse>
    implements $PembayaranHistoryResponseCopyWith<$Res> {
  _$PembayaranHistoryResponseCopyWithImpl(this._value, this._then);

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
              as List<PembayaranHistoryModel>?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PembayaranHistoryResponseImplCopyWith<$Res>
    implements $PembayaranHistoryResponseCopyWith<$Res> {
  factory _$$PembayaranHistoryResponseImplCopyWith(
          _$PembayaranHistoryResponseImpl value,
          $Res Function(_$PembayaranHistoryResponseImpl) then) =
      __$$PembayaranHistoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<PembayaranHistoryModel>? data, String message});
}

/// @nodoc
class __$$PembayaranHistoryResponseImplCopyWithImpl<$Res>
    extends _$PembayaranHistoryResponseCopyWithImpl<$Res,
        _$PembayaranHistoryResponseImpl>
    implements _$$PembayaranHistoryResponseImplCopyWith<$Res> {
  __$$PembayaranHistoryResponseImplCopyWithImpl(
      _$PembayaranHistoryResponseImpl _value,
      $Res Function(_$PembayaranHistoryResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? message = null,
  }) {
    return _then(_$PembayaranHistoryResponseImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PembayaranHistoryModel>?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PembayaranHistoryResponseImpl implements _PembayaranHistoryResponse {
  const _$PembayaranHistoryResponseImpl(
      {final List<PembayaranHistoryModel>? data, required this.message})
      : _data = data;

  factory _$PembayaranHistoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PembayaranHistoryResponseImplFromJson(json);

  final List<PembayaranHistoryModel>? _data;
  @override
  List<PembayaranHistoryModel>? get data {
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
    return 'PembayaranHistoryResponse(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PembayaranHistoryResponseImpl &&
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
  _$$PembayaranHistoryResponseImplCopyWith<_$PembayaranHistoryResponseImpl>
      get copyWith => __$$PembayaranHistoryResponseImplCopyWithImpl<
          _$PembayaranHistoryResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PembayaranHistoryResponseImplToJson(
      this,
    );
  }
}

abstract class _PembayaranHistoryResponse implements PembayaranHistoryResponse {
  const factory _PembayaranHistoryResponse(
      {final List<PembayaranHistoryModel>? data,
      required final String message}) = _$PembayaranHistoryResponseImpl;

  factory _PembayaranHistoryResponse.fromJson(Map<String, dynamic> json) =
      _$PembayaranHistoryResponseImpl.fromJson;

  @override
  List<PembayaranHistoryModel>? get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$PembayaranHistoryResponseImplCopyWith<_$PembayaranHistoryResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
