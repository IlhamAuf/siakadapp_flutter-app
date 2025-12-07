import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(name: 'user_id') required int userId,
    required String role,
    @JsonKey(name: 'nama_lengkap') required String namaLengkap,
    required String email,
    @JsonKey(name: 'mahasiswa_id') int? mahasiswaId,
    @JsonKey(name: 'dosen_id') int? dosenId,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
