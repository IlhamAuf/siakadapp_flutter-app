import 'package:json_annotation/json_annotation.dart';

part 'register_mahasiswa_request.g.dart';

@JsonSerializable()
class RegisterMahasiswaRequest {
  @JsonKey(name: 'mahasiswa_id')
  final int mahasiswaId;
  final String username;
  final String password;

  const RegisterMahasiswaRequest({
    required this.mahasiswaId,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() => _$RegisterMahasiswaRequestToJson(this);
}
