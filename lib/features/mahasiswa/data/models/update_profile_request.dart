import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_request.g.dart';

@JsonSerializable()
class UpdateProfileRequest {
  final String? email;
  @JsonKey(name: 'no_telp')
  final String? noTelp;
  final String? alamat;
  @JsonKey(name: 'foto_url')
  final String? fotoUrl;

  UpdateProfileRequest({
    this.email,
    this.noTelp,
    this.alamat,
    this.fotoUrl,
  });

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}
