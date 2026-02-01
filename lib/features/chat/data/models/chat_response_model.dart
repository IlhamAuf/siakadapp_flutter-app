import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_response_model.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ChatResponseModel<T> {
  final bool success;
  final T? data;
  final String? message;

  ChatResponseModel({
    required this.success,
    this.data,
    this.message,
  });

  factory ChatResponseModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ChatResponseModelFromJson(json, fromJsonT);
}
