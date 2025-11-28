// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'berita_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BeritaModel _$BeritaModelFromJson(Map<String, dynamic> json) {
  return _BeritaModel.fromJson(json);
}

/// @nodoc
mixin _$BeritaModel {
  @JsonKey(name: 'berita_id')
  int get beritaId => throw _privateConstructorUsedError;
  String get judul => throw _privateConstructorUsedError;
  String get konten => throw _privateConstructorUsedError;
  String get penulis => throw _privateConstructorUsedError;
  String get kategori => throw _privateConstructorUsedError;
  @JsonKey(name: 'tanggal_terbit')
  String get tanggalTerbit => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BeritaModelCopyWith<BeritaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BeritaModelCopyWith<$Res> {
  factory $BeritaModelCopyWith(
          BeritaModel value, $Res Function(BeritaModel) then) =
      _$BeritaModelCopyWithImpl<$Res, BeritaModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'berita_id') int beritaId,
      String judul,
      String konten,
      String penulis,
      String kategori,
      @JsonKey(name: 'tanggal_terbit') String tanggalTerbit});
}

/// @nodoc
class _$BeritaModelCopyWithImpl<$Res, $Val extends BeritaModel>
    implements $BeritaModelCopyWith<$Res> {
  _$BeritaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? beritaId = null,
    Object? judul = null,
    Object? konten = null,
    Object? penulis = null,
    Object? kategori = null,
    Object? tanggalTerbit = null,
  }) {
    return _then(_value.copyWith(
      beritaId: null == beritaId
          ? _value.beritaId
          : beritaId // ignore: cast_nullable_to_non_nullable
              as int,
      judul: null == judul
          ? _value.judul
          : judul // ignore: cast_nullable_to_non_nullable
              as String,
      konten: null == konten
          ? _value.konten
          : konten // ignore: cast_nullable_to_non_nullable
              as String,
      penulis: null == penulis
          ? _value.penulis
          : penulis // ignore: cast_nullable_to_non_nullable
              as String,
      kategori: null == kategori
          ? _value.kategori
          : kategori // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalTerbit: null == tanggalTerbit
          ? _value.tanggalTerbit
          : tanggalTerbit // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BeritaModelImplCopyWith<$Res>
    implements $BeritaModelCopyWith<$Res> {
  factory _$$BeritaModelImplCopyWith(
          _$BeritaModelImpl value, $Res Function(_$BeritaModelImpl) then) =
      __$$BeritaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'berita_id') int beritaId,
      String judul,
      String konten,
      String penulis,
      String kategori,
      @JsonKey(name: 'tanggal_terbit') String tanggalTerbit});
}

/// @nodoc
class __$$BeritaModelImplCopyWithImpl<$Res>
    extends _$BeritaModelCopyWithImpl<$Res, _$BeritaModelImpl>
    implements _$$BeritaModelImplCopyWith<$Res> {
  __$$BeritaModelImplCopyWithImpl(
      _$BeritaModelImpl _value, $Res Function(_$BeritaModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? beritaId = null,
    Object? judul = null,
    Object? konten = null,
    Object? penulis = null,
    Object? kategori = null,
    Object? tanggalTerbit = null,
  }) {
    return _then(_$BeritaModelImpl(
      beritaId: null == beritaId
          ? _value.beritaId
          : beritaId // ignore: cast_nullable_to_non_nullable
              as int,
      judul: null == judul
          ? _value.judul
          : judul // ignore: cast_nullable_to_non_nullable
              as String,
      konten: null == konten
          ? _value.konten
          : konten // ignore: cast_nullable_to_non_nullable
              as String,
      penulis: null == penulis
          ? _value.penulis
          : penulis // ignore: cast_nullable_to_non_nullable
              as String,
      kategori: null == kategori
          ? _value.kategori
          : kategori // ignore: cast_nullable_to_non_nullable
              as String,
      tanggalTerbit: null == tanggalTerbit
          ? _value.tanggalTerbit
          : tanggalTerbit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BeritaModelImpl implements _BeritaModel {
  const _$BeritaModelImpl(
      {@JsonKey(name: 'berita_id') required this.beritaId,
      required this.judul,
      required this.konten,
      required this.penulis,
      required this.kategori,
      @JsonKey(name: 'tanggal_terbit') required this.tanggalTerbit});

  factory _$BeritaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BeritaModelImplFromJson(json);

  @override
  @JsonKey(name: 'berita_id')
  final int beritaId;
  @override
  final String judul;
  @override
  final String konten;
  @override
  final String penulis;
  @override
  final String kategori;
  @override
  @JsonKey(name: 'tanggal_terbit')
  final String tanggalTerbit;

  @override
  String toString() {
    return 'BeritaModel(beritaId: $beritaId, judul: $judul, konten: $konten, penulis: $penulis, kategori: $kategori, tanggalTerbit: $tanggalTerbit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BeritaModelImpl &&
            (identical(other.beritaId, beritaId) ||
                other.beritaId == beritaId) &&
            (identical(other.judul, judul) || other.judul == judul) &&
            (identical(other.konten, konten) || other.konten == konten) &&
            (identical(other.penulis, penulis) || other.penulis == penulis) &&
            (identical(other.kategori, kategori) ||
                other.kategori == kategori) &&
            (identical(other.tanggalTerbit, tanggalTerbit) ||
                other.tanggalTerbit == tanggalTerbit));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, beritaId, judul, konten, penulis, kategori, tanggalTerbit);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BeritaModelImplCopyWith<_$BeritaModelImpl> get copyWith =>
      __$$BeritaModelImplCopyWithImpl<_$BeritaModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BeritaModelImplToJson(
      this,
    );
  }
}

abstract class _BeritaModel implements BeritaModel {
  const factory _BeritaModel(
      {@JsonKey(name: 'berita_id') required final int beritaId,
      required final String judul,
      required final String konten,
      required final String penulis,
      required final String kategori,
      @JsonKey(name: 'tanggal_terbit')
      required final String tanggalTerbit}) = _$BeritaModelImpl;

  factory _BeritaModel.fromJson(Map<String, dynamic> json) =
      _$BeritaModelImpl.fromJson;

  @override
  @JsonKey(name: 'berita_id')
  int get beritaId;
  @override
  String get judul;
  @override
  String get konten;
  @override
  String get penulis;
  @override
  String get kategori;
  @override
  @JsonKey(name: 'tanggal_terbit')
  String get tanggalTerbit;
  @override
  @JsonKey(ignore: true)
  _$$BeritaModelImplCopyWith<_$BeritaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
