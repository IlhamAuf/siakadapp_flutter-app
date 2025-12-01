import 'package:json_annotation/json_annotation.dart';

part 'register_dosen_request.g.dart';

@JsonSerializable()
class RegisterDosenRequest {
  @JsonKey(name: 'dosen_id')
  final int dosenId;
  final String username;
  final String password;

  const RegisterDosenRequest({
    required this.dosenId,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() => _$RegisterDosenRequestToJson(this);
}
