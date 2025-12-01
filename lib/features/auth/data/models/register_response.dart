import 'package:json_annotation/json_annotation.dart';

part 'register_response.g.dart';

@JsonSerializable()
class RegisterResponse {
  final String message;
  final RegisterUserData data;

  const RegisterResponse({
    required this.message,
    required this.data,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseFromJson(json);
}

@JsonSerializable()
class RegisterUserData {
  @JsonKey(name: 'pengguna_id')
  final int penggunaId;
  final String username;
  final String role;
  final String nama;

  const RegisterUserData({
    required this.penggunaId,
    required this.username,
    required this.role,
    required this.nama,
  });

  factory RegisterUserData.fromJson(Map<String, dynamic> json) =>
      _$RegisterUserDataFromJson(json);
}
