// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

JoinRequestModel _$JoinRequestModelFromJson(Map<String, dynamic> json) {
  return _JoinRequestModel.fromJson(json);
}

/// @nodoc
mixin _$JoinRequestModel {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name')
  String get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_role')
  String get userRole => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'requested_at')
  DateTime get requestedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'conversation_id')
  int get conversationId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $JoinRequestModelCopyWith<JoinRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JoinRequestModelCopyWith<$Res> {
  factory $JoinRequestModelCopyWith(
          JoinRequestModel value, $Res Function(JoinRequestModel) then) =
      _$JoinRequestModelCopyWithImpl<$Res, JoinRequestModel>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'user_id') int userId,
      @JsonKey(name: 'user_name') String userName,
      @JsonKey(name: 'user_role') String userRole,
      String message,
      @JsonKey(name: 'requested_at') DateTime requestedAt,
      @JsonKey(name: 'conversation_id') int conversationId,
      String status});
}

/// @nodoc
class _$JoinRequestModelCopyWithImpl<$Res, $Val extends JoinRequestModel>
    implements $JoinRequestModelCopyWith<$Res> {
  _$JoinRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = null,
    Object? userRole = null,
    Object? message = null,
    Object? requestedAt = null,
    Object? conversationId = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      userRole: null == userRole
          ? _value.userRole
          : userRole // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      requestedAt: null == requestedAt
          ? _value.requestedAt
          : requestedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      conversationId: null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$JoinRequestModelImplCopyWith<$Res>
    implements $JoinRequestModelCopyWith<$Res> {
  factory _$$JoinRequestModelImplCopyWith(_$JoinRequestModelImpl value,
          $Res Function(_$JoinRequestModelImpl) then) =
      __$$JoinRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'user_id') int userId,
      @JsonKey(name: 'user_name') String userName,
      @JsonKey(name: 'user_role') String userRole,
      String message,
      @JsonKey(name: 'requested_at') DateTime requestedAt,
      @JsonKey(name: 'conversation_id') int conversationId,
      String status});
}

/// @nodoc
class __$$JoinRequestModelImplCopyWithImpl<$Res>
    extends _$JoinRequestModelCopyWithImpl<$Res, _$JoinRequestModelImpl>
    implements _$$JoinRequestModelImplCopyWith<$Res> {
  __$$JoinRequestModelImplCopyWithImpl(_$JoinRequestModelImpl _value,
      $Res Function(_$JoinRequestModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = null,
    Object? userRole = null,
    Object? message = null,
    Object? requestedAt = null,
    Object? conversationId = null,
    Object? status = null,
  }) {
    return _then(_$JoinRequestModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      userRole: null == userRole
          ? _value.userRole
          : userRole // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      requestedAt: null == requestedAt
          ? _value.requestedAt
          : requestedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      conversationId: null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$JoinRequestModelImpl implements _JoinRequestModel {
  const _$JoinRequestModelImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'user_name') required this.userName,
      @JsonKey(name: 'user_role') required this.userRole,
      required this.message,
      @JsonKey(name: 'requested_at') required this.requestedAt,
      @JsonKey(name: 'conversation_id') this.conversationId = 0,
      this.status = 'pending'});

  factory _$JoinRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$JoinRequestModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'user_id')
  final int userId;
  @override
  @JsonKey(name: 'user_name')
  final String userName;
  @override
  @JsonKey(name: 'user_role')
  final String userRole;
  @override
  final String message;
  @override
  @JsonKey(name: 'requested_at')
  final DateTime requestedAt;
  @override
  @JsonKey(name: 'conversation_id')
  final int conversationId;
  @override
  @JsonKey()
  final String status;

  @override
  String toString() {
    return 'JoinRequestModel(id: $id, userId: $userId, userName: $userName, userRole: $userRole, message: $message, requestedAt: $requestedAt, conversationId: $conversationId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JoinRequestModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userRole, userRole) ||
                other.userRole == userRole) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.requestedAt, requestedAt) ||
                other.requestedAt == requestedAt) &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, userName, userRole,
      message, requestedAt, conversationId, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$JoinRequestModelImplCopyWith<_$JoinRequestModelImpl> get copyWith =>
      __$$JoinRequestModelImplCopyWithImpl<_$JoinRequestModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JoinRequestModelImplToJson(
      this,
    );
  }
}

abstract class _JoinRequestModel implements JoinRequestModel {
  const factory _JoinRequestModel(
      {required final int id,
      @JsonKey(name: 'user_id') required final int userId,
      @JsonKey(name: 'user_name') required final String userName,
      @JsonKey(name: 'user_role') required final String userRole,
      required final String message,
      @JsonKey(name: 'requested_at') required final DateTime requestedAt,
      @JsonKey(name: 'conversation_id') final int conversationId,
      final String status}) = _$JoinRequestModelImpl;

  factory _JoinRequestModel.fromJson(Map<String, dynamic> json) =
      _$JoinRequestModelImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'user_id')
  int get userId;
  @override
  @JsonKey(name: 'user_name')
  String get userName;
  @override
  @JsonKey(name: 'user_role')
  String get userRole;
  @override
  String get message;
  @override
  @JsonKey(name: 'requested_at')
  DateTime get requestedAt;
  @override
  @JsonKey(name: 'conversation_id')
  int get conversationId;
  @override
  String get status;
  @override
  @JsonKey(ignore: true)
  _$$JoinRequestModelImplCopyWith<_$JoinRequestModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
