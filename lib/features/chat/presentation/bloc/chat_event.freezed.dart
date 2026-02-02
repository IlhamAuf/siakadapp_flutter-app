// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ChatEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatEventCopyWith<$Res> {
  factory $ChatEventCopyWith(ChatEvent value, $Res Function(ChatEvent) then) =
      _$ChatEventCopyWithImpl<$Res, ChatEvent>;
}

/// @nodoc
class _$ChatEventCopyWithImpl<$Res, $Val extends ChatEvent>
    implements $ChatEventCopyWith<$Res> {
  _$ChatEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ConnectChatImplCopyWith<$Res> {
  factory _$$ConnectChatImplCopyWith(
          _$ConnectChatImpl value, $Res Function(_$ConnectChatImpl) then) =
      __$$ConnectChatImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String token});
}

/// @nodoc
class __$$ConnectChatImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$ConnectChatImpl>
    implements _$$ConnectChatImplCopyWith<$Res> {
  __$$ConnectChatImplCopyWithImpl(
      _$ConnectChatImpl _value, $Res Function(_$ConnectChatImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
  }) {
    return _then(_$ConnectChatImpl(
      null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ConnectChatImpl implements ConnectChat {
  const _$ConnectChatImpl(this.token);

  @override
  final String token;

  @override
  String toString() {
    return 'ChatEvent.connect(token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectChatImpl &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectChatImplCopyWith<_$ConnectChatImpl> get copyWith =>
      __$$ConnectChatImplCopyWithImpl<_$ConnectChatImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return connect(token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return connect?.call(token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (connect != null) {
      return connect(token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return connect(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return connect?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (connect != null) {
      return connect(this);
    }
    return orElse();
  }
}

abstract class ConnectChat implements ChatEvent {
  const factory ConnectChat(final String token) = _$ConnectChatImpl;

  String get token;
  @JsonKey(ignore: true)
  _$$ConnectChatImplCopyWith<_$ConnectChatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DisconnectChatImplCopyWith<$Res> {
  factory _$$DisconnectChatImplCopyWith(_$DisconnectChatImpl value,
          $Res Function(_$DisconnectChatImpl) then) =
      __$$DisconnectChatImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DisconnectChatImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$DisconnectChatImpl>
    implements _$$DisconnectChatImplCopyWith<$Res> {
  __$$DisconnectChatImplCopyWithImpl(
      _$DisconnectChatImpl _value, $Res Function(_$DisconnectChatImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$DisconnectChatImpl implements DisconnectChat {
  const _$DisconnectChatImpl();

  @override
  String toString() {
    return 'ChatEvent.disconnect()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$DisconnectChatImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return disconnect();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return disconnect?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (disconnect != null) {
      return disconnect();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return disconnect(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return disconnect?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (disconnect != null) {
      return disconnect(this);
    }
    return orElse();
  }
}

abstract class DisconnectChat implements ChatEvent {
  const factory DisconnectChat() = _$DisconnectChatImpl;
}

/// @nodoc
abstract class _$$LoadConversationsImplCopyWith<$Res> {
  factory _$$LoadConversationsImplCopyWith(_$LoadConversationsImpl value,
          $Res Function(_$LoadConversationsImpl) then) =
      __$$LoadConversationsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadConversationsImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$LoadConversationsImpl>
    implements _$$LoadConversationsImplCopyWith<$Res> {
  __$$LoadConversationsImplCopyWithImpl(_$LoadConversationsImpl _value,
      $Res Function(_$LoadConversationsImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadConversationsImpl implements LoadConversations {
  const _$LoadConversationsImpl();

  @override
  String toString() {
    return 'ChatEvent.loadConversations()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadConversationsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return loadConversations();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return loadConversations?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadConversations != null) {
      return loadConversations();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return loadConversations(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return loadConversations?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadConversations != null) {
      return loadConversations(this);
    }
    return orElse();
  }
}

abstract class LoadConversations implements ChatEvent {
  const factory LoadConversations() = _$LoadConversationsImpl;
}

/// @nodoc
abstract class _$$LoadMessagesImplCopyWith<$Res> {
  factory _$$LoadMessagesImplCopyWith(
          _$LoadMessagesImpl value, $Res Function(_$LoadMessagesImpl) then) =
      __$$LoadMessagesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int conversationId});
}

/// @nodoc
class __$$LoadMessagesImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$LoadMessagesImpl>
    implements _$$LoadMessagesImplCopyWith<$Res> {
  __$$LoadMessagesImplCopyWithImpl(
      _$LoadMessagesImpl _value, $Res Function(_$LoadMessagesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversationId = null,
  }) {
    return _then(_$LoadMessagesImpl(
      null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$LoadMessagesImpl implements LoadMessages {
  const _$LoadMessagesImpl(this.conversationId);

  @override
  final int conversationId;

  @override
  String toString() {
    return 'ChatEvent.loadMessages(conversationId: $conversationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadMessagesImpl &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, conversationId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadMessagesImplCopyWith<_$LoadMessagesImpl> get copyWith =>
      __$$LoadMessagesImplCopyWithImpl<_$LoadMessagesImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return loadMessages(conversationId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return loadMessages?.call(conversationId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadMessages != null) {
      return loadMessages(conversationId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return loadMessages(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return loadMessages?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadMessages != null) {
      return loadMessages(this);
    }
    return orElse();
  }
}

abstract class LoadMessages implements ChatEvent {
  const factory LoadMessages(final int conversationId) = _$LoadMessagesImpl;

  int get conversationId;
  @JsonKey(ignore: true)
  _$$LoadMessagesImplCopyWith<_$LoadMessagesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SendMessageImplCopyWith<$Res> {
  factory _$$SendMessageImplCopyWith(
          _$SendMessageImpl value, $Res Function(_$SendMessageImpl) then) =
      __$$SendMessageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int conversationId, String content});
}

/// @nodoc
class __$$SendMessageImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$SendMessageImpl>
    implements _$$SendMessageImplCopyWith<$Res> {
  __$$SendMessageImplCopyWithImpl(
      _$SendMessageImpl _value, $Res Function(_$SendMessageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversationId = null,
    Object? content = null,
  }) {
    return _then(_$SendMessageImpl(
      null == conversationId
          ? _value.conversationId
          : conversationId // ignore: cast_nullable_to_non_nullable
              as int,
      null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SendMessageImpl implements SendMessage {
  const _$SendMessageImpl(this.conversationId, this.content);

  @override
  final int conversationId;
  @override
  final String content;

  @override
  String toString() {
    return 'ChatEvent.sendMessage(conversationId: $conversationId, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendMessageImpl &&
            (identical(other.conversationId, conversationId) ||
                other.conversationId == conversationId) &&
            (identical(other.content, content) || other.content == content));
  }

  @override
  int get hashCode => Object.hash(runtimeType, conversationId, content);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SendMessageImplCopyWith<_$SendMessageImpl> get copyWith =>
      __$$SendMessageImplCopyWithImpl<_$SendMessageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return sendMessage(conversationId, content);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return sendMessage?.call(conversationId, content);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (sendMessage != null) {
      return sendMessage(conversationId, content);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return sendMessage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return sendMessage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (sendMessage != null) {
      return sendMessage(this);
    }
    return orElse();
  }
}

abstract class SendMessage implements ChatEvent {
  const factory SendMessage(final int conversationId, final String content) =
      _$SendMessageImpl;

  int get conversationId;
  String get content;
  @JsonKey(ignore: true)
  _$$SendMessageImplCopyWith<_$SendMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreateConversationImplCopyWith<$Res> {
  factory _$$CreateConversationImplCopyWith(_$CreateConversationImpl value,
          $Res Function(_$CreateConversationImpl) then) =
      __$$CreateConversationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String name, List<int> participantIds, String type});
}

/// @nodoc
class __$$CreateConversationImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$CreateConversationImpl>
    implements _$$CreateConversationImplCopyWith<$Res> {
  __$$CreateConversationImplCopyWithImpl(_$CreateConversationImpl _value,
      $Res Function(_$CreateConversationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? participantIds = null,
    Object? type = null,
  }) {
    return _then(_$CreateConversationImpl(
      null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      null == participantIds
          ? _value._participantIds
          : participantIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$CreateConversationImpl implements CreateConversation {
  const _$CreateConversationImpl(
      this.name, final List<int> participantIds, this.type)
      : _participantIds = participantIds;

  @override
  final String name;
  final List<int> _participantIds;
  @override
  List<int> get participantIds {
    if (_participantIds is EqualUnmodifiableListView) return _participantIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participantIds);
  }

  @override
  final String type;

  @override
  String toString() {
    return 'ChatEvent.createConversation(name: $name, participantIds: $participantIds, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateConversationImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._participantIds, _participantIds) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name,
      const DeepCollectionEquality().hash(_participantIds), type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateConversationImplCopyWith<_$CreateConversationImpl> get copyWith =>
      __$$CreateConversationImplCopyWithImpl<_$CreateConversationImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return createConversation(name, participantIds, type);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return createConversation?.call(name, participantIds, type);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (createConversation != null) {
      return createConversation(name, participantIds, type);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return createConversation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return createConversation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (createConversation != null) {
      return createConversation(this);
    }
    return orElse();
  }
}

abstract class CreateConversation implements ChatEvent {
  const factory CreateConversation(
      final String name,
      final List<int> participantIds,
      final String type) = _$CreateConversationImpl;

  String get name;
  List<int> get participantIds;
  String get type;
  @JsonKey(ignore: true)
  _$$CreateConversationImplCopyWith<_$CreateConversationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadCommunitiesImplCopyWith<$Res> {
  factory _$$LoadCommunitiesImplCopyWith(_$LoadCommunitiesImpl value,
          $Res Function(_$LoadCommunitiesImpl) then) =
      __$$LoadCommunitiesImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadCommunitiesImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$LoadCommunitiesImpl>
    implements _$$LoadCommunitiesImplCopyWith<$Res> {
  __$$LoadCommunitiesImplCopyWithImpl(
      _$LoadCommunitiesImpl _value, $Res Function(_$LoadCommunitiesImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadCommunitiesImpl implements LoadCommunities {
  const _$LoadCommunitiesImpl();

  @override
  String toString() {
    return 'ChatEvent.loadCommunities()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadCommunitiesImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return loadCommunities();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return loadCommunities?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadCommunities != null) {
      return loadCommunities();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return loadCommunities(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return loadCommunities?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadCommunities != null) {
      return loadCommunities(this);
    }
    return orElse();
  }
}

abstract class LoadCommunities implements ChatEvent {
  const factory LoadCommunities() = _$LoadCommunitiesImpl;
}

/// @nodoc
abstract class _$$JoinCommunityImplCopyWith<$Res> {
  factory _$$JoinCommunityImplCopyWith(
          _$JoinCommunityImpl value, $Res Function(_$JoinCommunityImpl) then) =
      __$$JoinCommunityImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int communityId});
}

/// @nodoc
class __$$JoinCommunityImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$JoinCommunityImpl>
    implements _$$JoinCommunityImplCopyWith<$Res> {
  __$$JoinCommunityImplCopyWithImpl(
      _$JoinCommunityImpl _value, $Res Function(_$JoinCommunityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? communityId = null,
  }) {
    return _then(_$JoinCommunityImpl(
      null == communityId
          ? _value.communityId
          : communityId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$JoinCommunityImpl implements JoinCommunity {
  const _$JoinCommunityImpl(this.communityId);

  @override
  final int communityId;

  @override
  String toString() {
    return 'ChatEvent.joinCommunity(communityId: $communityId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JoinCommunityImpl &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, communityId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$JoinCommunityImplCopyWith<_$JoinCommunityImpl> get copyWith =>
      __$$JoinCommunityImplCopyWithImpl<_$JoinCommunityImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return joinCommunity(communityId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return joinCommunity?.call(communityId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (joinCommunity != null) {
      return joinCommunity(communityId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return joinCommunity(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return joinCommunity?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (joinCommunity != null) {
      return joinCommunity(this);
    }
    return orElse();
  }
}

abstract class JoinCommunity implements ChatEvent {
  const factory JoinCommunity(final int communityId) = _$JoinCommunityImpl;

  int get communityId;
  @JsonKey(ignore: true)
  _$$JoinCommunityImplCopyWith<_$JoinCommunityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadJoinRequestsImplCopyWith<$Res> {
  factory _$$LoadJoinRequestsImplCopyWith(_$LoadJoinRequestsImpl value,
          $Res Function(_$LoadJoinRequestsImpl) then) =
      __$$LoadJoinRequestsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int communityId});
}

/// @nodoc
class __$$LoadJoinRequestsImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$LoadJoinRequestsImpl>
    implements _$$LoadJoinRequestsImplCopyWith<$Res> {
  __$$LoadJoinRequestsImplCopyWithImpl(_$LoadJoinRequestsImpl _value,
      $Res Function(_$LoadJoinRequestsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? communityId = null,
  }) {
    return _then(_$LoadJoinRequestsImpl(
      null == communityId
          ? _value.communityId
          : communityId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$LoadJoinRequestsImpl implements LoadJoinRequests {
  const _$LoadJoinRequestsImpl(this.communityId);

  @override
  final int communityId;

  @override
  String toString() {
    return 'ChatEvent.loadJoinRequests(communityId: $communityId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadJoinRequestsImpl &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, communityId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadJoinRequestsImplCopyWith<_$LoadJoinRequestsImpl> get copyWith =>
      __$$LoadJoinRequestsImplCopyWithImpl<_$LoadJoinRequestsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return loadJoinRequests(communityId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return loadJoinRequests?.call(communityId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadJoinRequests != null) {
      return loadJoinRequests(communityId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return loadJoinRequests(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return loadJoinRequests?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (loadJoinRequests != null) {
      return loadJoinRequests(this);
    }
    return orElse();
  }
}

abstract class LoadJoinRequests implements ChatEvent {
  const factory LoadJoinRequests(final int communityId) =
      _$LoadJoinRequestsImpl;

  int get communityId;
  @JsonKey(ignore: true)
  _$$LoadJoinRequestsImplCopyWith<_$LoadJoinRequestsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ApproveJoinRequestImplCopyWith<$Res> {
  factory _$$ApproveJoinRequestImplCopyWith(_$ApproveJoinRequestImpl value,
          $Res Function(_$ApproveJoinRequestImpl) then) =
      __$$ApproveJoinRequestImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int communityId, int userId});
}

/// @nodoc
class __$$ApproveJoinRequestImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$ApproveJoinRequestImpl>
    implements _$$ApproveJoinRequestImplCopyWith<$Res> {
  __$$ApproveJoinRequestImplCopyWithImpl(_$ApproveJoinRequestImpl _value,
      $Res Function(_$ApproveJoinRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? communityId = null,
    Object? userId = null,
  }) {
    return _then(_$ApproveJoinRequestImpl(
      null == communityId
          ? _value.communityId
          : communityId // ignore: cast_nullable_to_non_nullable
              as int,
      null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ApproveJoinRequestImpl implements ApproveJoinRequest {
  const _$ApproveJoinRequestImpl(this.communityId, this.userId);

  @override
  final int communityId;
  @override
  final int userId;

  @override
  String toString() {
    return 'ChatEvent.approveJoinRequest(communityId: $communityId, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApproveJoinRequestImpl &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, communityId, userId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApproveJoinRequestImplCopyWith<_$ApproveJoinRequestImpl> get copyWith =>
      __$$ApproveJoinRequestImplCopyWithImpl<_$ApproveJoinRequestImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return approveJoinRequest(communityId, userId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return approveJoinRequest?.call(communityId, userId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (approveJoinRequest != null) {
      return approveJoinRequest(communityId, userId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return approveJoinRequest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return approveJoinRequest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (approveJoinRequest != null) {
      return approveJoinRequest(this);
    }
    return orElse();
  }
}

abstract class ApproveJoinRequest implements ChatEvent {
  const factory ApproveJoinRequest(final int communityId, final int userId) =
      _$ApproveJoinRequestImpl;

  int get communityId;
  int get userId;
  @JsonKey(ignore: true)
  _$$ApproveJoinRequestImplCopyWith<_$ApproveJoinRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RejectJoinRequestImplCopyWith<$Res> {
  factory _$$RejectJoinRequestImplCopyWith(_$RejectJoinRequestImpl value,
          $Res Function(_$RejectJoinRequestImpl) then) =
      __$$RejectJoinRequestImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int communityId, int userId});
}

/// @nodoc
class __$$RejectJoinRequestImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$RejectJoinRequestImpl>
    implements _$$RejectJoinRequestImplCopyWith<$Res> {
  __$$RejectJoinRequestImplCopyWithImpl(_$RejectJoinRequestImpl _value,
      $Res Function(_$RejectJoinRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? communityId = null,
    Object? userId = null,
  }) {
    return _then(_$RejectJoinRequestImpl(
      null == communityId
          ? _value.communityId
          : communityId // ignore: cast_nullable_to_non_nullable
              as int,
      null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$RejectJoinRequestImpl implements RejectJoinRequest {
  const _$RejectJoinRequestImpl(this.communityId, this.userId);

  @override
  final int communityId;
  @override
  final int userId;

  @override
  String toString() {
    return 'ChatEvent.rejectJoinRequest(communityId: $communityId, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RejectJoinRequestImpl &&
            (identical(other.communityId, communityId) ||
                other.communityId == communityId) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, communityId, userId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RejectJoinRequestImplCopyWith<_$RejectJoinRequestImpl> get copyWith =>
      __$$RejectJoinRequestImplCopyWithImpl<_$RejectJoinRequestImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return rejectJoinRequest(communityId, userId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return rejectJoinRequest?.call(communityId, userId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (rejectJoinRequest != null) {
      return rejectJoinRequest(communityId, userId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return rejectJoinRequest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return rejectJoinRequest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (rejectJoinRequest != null) {
      return rejectJoinRequest(this);
    }
    return orElse();
  }
}

abstract class RejectJoinRequest implements ChatEvent {
  const factory RejectJoinRequest(final int communityId, final int userId) =
      _$RejectJoinRequestImpl;

  int get communityId;
  int get userId;
  @JsonKey(ignore: true)
  _$$RejectJoinRequestImplCopyWith<_$RejectJoinRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReceiveMessageImplCopyWith<$Res> {
  factory _$$ReceiveMessageImplCopyWith(_$ReceiveMessageImpl value,
          $Res Function(_$ReceiveMessageImpl) then) =
      __$$ReceiveMessageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Message message});
}

/// @nodoc
class __$$ReceiveMessageImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$ReceiveMessageImpl>
    implements _$$ReceiveMessageImplCopyWith<$Res> {
  __$$ReceiveMessageImplCopyWithImpl(
      _$ReceiveMessageImpl _value, $Res Function(_$ReceiveMessageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ReceiveMessageImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as Message,
    ));
  }
}

/// @nodoc

class _$ReceiveMessageImpl implements ReceiveMessage {
  const _$ReceiveMessageImpl(this.message);

  @override
  final Message message;

  @override
  String toString() {
    return 'ChatEvent.receiveMessage(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiveMessageImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiveMessageImplCopyWith<_$ReceiveMessageImpl> get copyWith =>
      __$$ReceiveMessageImplCopyWithImpl<_$ReceiveMessageImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) connect,
    required TResult Function() disconnect,
    required TResult Function() loadConversations,
    required TResult Function(int conversationId) loadMessages,
    required TResult Function(int conversationId, String content) sendMessage,
    required TResult Function(
            String name, List<int> participantIds, String type)
        createConversation,
    required TResult Function() loadCommunities,
    required TResult Function(int communityId) joinCommunity,
    required TResult Function(int communityId) loadJoinRequests,
    required TResult Function(int communityId, int userId) approveJoinRequest,
    required TResult Function(int communityId, int userId) rejectJoinRequest,
    required TResult Function(Message message) receiveMessage,
  }) {
    return receiveMessage(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? connect,
    TResult? Function()? disconnect,
    TResult? Function()? loadConversations,
    TResult? Function(int conversationId)? loadMessages,
    TResult? Function(int conversationId, String content)? sendMessage,
    TResult? Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult? Function()? loadCommunities,
    TResult? Function(int communityId)? joinCommunity,
    TResult? Function(int communityId)? loadJoinRequests,
    TResult? Function(int communityId, int userId)? approveJoinRequest,
    TResult? Function(int communityId, int userId)? rejectJoinRequest,
    TResult? Function(Message message)? receiveMessage,
  }) {
    return receiveMessage?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? connect,
    TResult Function()? disconnect,
    TResult Function()? loadConversations,
    TResult Function(int conversationId)? loadMessages,
    TResult Function(int conversationId, String content)? sendMessage,
    TResult Function(String name, List<int> participantIds, String type)?
        createConversation,
    TResult Function()? loadCommunities,
    TResult Function(int communityId)? joinCommunity,
    TResult Function(int communityId)? loadJoinRequests,
    TResult Function(int communityId, int userId)? approveJoinRequest,
    TResult Function(int communityId, int userId)? rejectJoinRequest,
    TResult Function(Message message)? receiveMessage,
    required TResult orElse(),
  }) {
    if (receiveMessage != null) {
      return receiveMessage(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectChat value) connect,
    required TResult Function(DisconnectChat value) disconnect,
    required TResult Function(LoadConversations value) loadConversations,
    required TResult Function(LoadMessages value) loadMessages,
    required TResult Function(SendMessage value) sendMessage,
    required TResult Function(CreateConversation value) createConversation,
    required TResult Function(LoadCommunities value) loadCommunities,
    required TResult Function(JoinCommunity value) joinCommunity,
    required TResult Function(LoadJoinRequests value) loadJoinRequests,
    required TResult Function(ApproveJoinRequest value) approveJoinRequest,
    required TResult Function(RejectJoinRequest value) rejectJoinRequest,
    required TResult Function(ReceiveMessage value) receiveMessage,
  }) {
    return receiveMessage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectChat value)? connect,
    TResult? Function(DisconnectChat value)? disconnect,
    TResult? Function(LoadConversations value)? loadConversations,
    TResult? Function(LoadMessages value)? loadMessages,
    TResult? Function(SendMessage value)? sendMessage,
    TResult? Function(CreateConversation value)? createConversation,
    TResult? Function(LoadCommunities value)? loadCommunities,
    TResult? Function(JoinCommunity value)? joinCommunity,
    TResult? Function(LoadJoinRequests value)? loadJoinRequests,
    TResult? Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult? Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult? Function(ReceiveMessage value)? receiveMessage,
  }) {
    return receiveMessage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectChat value)? connect,
    TResult Function(DisconnectChat value)? disconnect,
    TResult Function(LoadConversations value)? loadConversations,
    TResult Function(LoadMessages value)? loadMessages,
    TResult Function(SendMessage value)? sendMessage,
    TResult Function(CreateConversation value)? createConversation,
    TResult Function(LoadCommunities value)? loadCommunities,
    TResult Function(JoinCommunity value)? joinCommunity,
    TResult Function(LoadJoinRequests value)? loadJoinRequests,
    TResult Function(ApproveJoinRequest value)? approveJoinRequest,
    TResult Function(RejectJoinRequest value)? rejectJoinRequest,
    TResult Function(ReceiveMessage value)? receiveMessage,
    required TResult orElse(),
  }) {
    if (receiveMessage != null) {
      return receiveMessage(this);
    }
    return orElse();
  }
}

abstract class ReceiveMessage implements ChatEvent {
  const factory ReceiveMessage(final Message message) = _$ReceiveMessageImpl;

  Message get message;
  @JsonKey(ignore: true)
  _$$ReceiveMessageImplCopyWith<_$ReceiveMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
