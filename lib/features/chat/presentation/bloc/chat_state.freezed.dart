// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ChatState {
  bool get isConnected => throw _privateConstructorUsedError;
  bool get isLoadingConversations => throw _privateConstructorUsedError;
  bool get isLoadingMessages => throw _privateConstructorUsedError;
  List<Conversation> get conversations => throw _privateConstructorUsedError;
  List<Conversation> get communities => throw _privateConstructorUsedError;
  bool get isLoadingCommunities => throw _privateConstructorUsedError;
  List<JoinRequest> get joinRequests => throw _privateConstructorUsedError;
  bool get isLoadingRequests => throw _privateConstructorUsedError;
  List<Message> get messages => throw _privateConstructorUsedError;
  int? get currentConversationId => throw _privateConstructorUsedError;
  String? get failure => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ChatStateCopyWith<ChatState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatStateCopyWith<$Res> {
  factory $ChatStateCopyWith(ChatState value, $Res Function(ChatState) then) =
      _$ChatStateCopyWithImpl<$Res, ChatState>;
  @useResult
  $Res call(
      {bool isConnected,
      bool isLoadingConversations,
      bool isLoadingMessages,
      List<Conversation> conversations,
      List<Conversation> communities,
      bool isLoadingCommunities,
      List<JoinRequest> joinRequests,
      bool isLoadingRequests,
      List<Message> messages,
      int? currentConversationId,
      String? failure});
}

/// @nodoc
class _$ChatStateCopyWithImpl<$Res, $Val extends ChatState>
    implements $ChatStateCopyWith<$Res> {
  _$ChatStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConnected = null,
    Object? isLoadingConversations = null,
    Object? isLoadingMessages = null,
    Object? conversations = null,
    Object? communities = null,
    Object? isLoadingCommunities = null,
    Object? joinRequests = null,
    Object? isLoadingRequests = null,
    Object? messages = null,
    Object? currentConversationId = freezed,
    Object? failure = freezed,
  }) {
    return _then(_value.copyWith(
      isConnected: null == isConnected
          ? _value.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingConversations: null == isLoadingConversations
          ? _value.isLoadingConversations
          : isLoadingConversations // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMessages: null == isLoadingMessages
          ? _value.isLoadingMessages
          : isLoadingMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      conversations: null == conversations
          ? _value.conversations
          : conversations // ignore: cast_nullable_to_non_nullable
              as List<Conversation>,
      communities: null == communities
          ? _value.communities
          : communities // ignore: cast_nullable_to_non_nullable
              as List<Conversation>,
      isLoadingCommunities: null == isLoadingCommunities
          ? _value.isLoadingCommunities
          : isLoadingCommunities // ignore: cast_nullable_to_non_nullable
              as bool,
      joinRequests: null == joinRequests
          ? _value.joinRequests
          : joinRequests // ignore: cast_nullable_to_non_nullable
              as List<JoinRequest>,
      isLoadingRequests: null == isLoadingRequests
          ? _value.isLoadingRequests
          : isLoadingRequests // ignore: cast_nullable_to_non_nullable
              as bool,
      messages: null == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<Message>,
      currentConversationId: freezed == currentConversationId
          ? _value.currentConversationId
          : currentConversationId // ignore: cast_nullable_to_non_nullable
              as int?,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatStateImplCopyWith<$Res>
    implements $ChatStateCopyWith<$Res> {
  factory _$$ChatStateImplCopyWith(
          _$ChatStateImpl value, $Res Function(_$ChatStateImpl) then) =
      __$$ChatStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isConnected,
      bool isLoadingConversations,
      bool isLoadingMessages,
      List<Conversation> conversations,
      List<Conversation> communities,
      bool isLoadingCommunities,
      List<JoinRequest> joinRequests,
      bool isLoadingRequests,
      List<Message> messages,
      int? currentConversationId,
      String? failure});
}

/// @nodoc
class __$$ChatStateImplCopyWithImpl<$Res>
    extends _$ChatStateCopyWithImpl<$Res, _$ChatStateImpl>
    implements _$$ChatStateImplCopyWith<$Res> {
  __$$ChatStateImplCopyWithImpl(
      _$ChatStateImpl _value, $Res Function(_$ChatStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConnected = null,
    Object? isLoadingConversations = null,
    Object? isLoadingMessages = null,
    Object? conversations = null,
    Object? communities = null,
    Object? isLoadingCommunities = null,
    Object? joinRequests = null,
    Object? isLoadingRequests = null,
    Object? messages = null,
    Object? currentConversationId = freezed,
    Object? failure = freezed,
  }) {
    return _then(_$ChatStateImpl(
      isConnected: null == isConnected
          ? _value.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingConversations: null == isLoadingConversations
          ? _value.isLoadingConversations
          : isLoadingConversations // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMessages: null == isLoadingMessages
          ? _value.isLoadingMessages
          : isLoadingMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      conversations: null == conversations
          ? _value._conversations
          : conversations // ignore: cast_nullable_to_non_nullable
              as List<Conversation>,
      communities: null == communities
          ? _value._communities
          : communities // ignore: cast_nullable_to_non_nullable
              as List<Conversation>,
      isLoadingCommunities: null == isLoadingCommunities
          ? _value.isLoadingCommunities
          : isLoadingCommunities // ignore: cast_nullable_to_non_nullable
              as bool,
      joinRequests: null == joinRequests
          ? _value._joinRequests
          : joinRequests // ignore: cast_nullable_to_non_nullable
              as List<JoinRequest>,
      isLoadingRequests: null == isLoadingRequests
          ? _value.isLoadingRequests
          : isLoadingRequests // ignore: cast_nullable_to_non_nullable
              as bool,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<Message>,
      currentConversationId: freezed == currentConversationId
          ? _value.currentConversationId
          : currentConversationId // ignore: cast_nullable_to_non_nullable
              as int?,
      failure: freezed == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ChatStateImpl implements _ChatState {
  const _$ChatStateImpl(
      {this.isConnected = false,
      this.isLoadingConversations = false,
      this.isLoadingMessages = false,
      final List<Conversation> conversations = const [],
      final List<Conversation> communities = const [],
      this.isLoadingCommunities = false,
      final List<JoinRequest> joinRequests = const [],
      this.isLoadingRequests = false,
      final List<Message> messages = const [],
      this.currentConversationId = null,
      this.failure = null})
      : _conversations = conversations,
        _communities = communities,
        _joinRequests = joinRequests,
        _messages = messages;

  @override
  @JsonKey()
  final bool isConnected;
  @override
  @JsonKey()
  final bool isLoadingConversations;
  @override
  @JsonKey()
  final bool isLoadingMessages;
  final List<Conversation> _conversations;
  @override
  @JsonKey()
  List<Conversation> get conversations {
    if (_conversations is EqualUnmodifiableListView) return _conversations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_conversations);
  }

  final List<Conversation> _communities;
  @override
  @JsonKey()
  List<Conversation> get communities {
    if (_communities is EqualUnmodifiableListView) return _communities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_communities);
  }

  @override
  @JsonKey()
  final bool isLoadingCommunities;
  final List<JoinRequest> _joinRequests;
  @override
  @JsonKey()
  List<JoinRequest> get joinRequests {
    if (_joinRequests is EqualUnmodifiableListView) return _joinRequests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_joinRequests);
  }

  @override
  @JsonKey()
  final bool isLoadingRequests;
  final List<Message> _messages;
  @override
  @JsonKey()
  List<Message> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  @JsonKey()
  final int? currentConversationId;
  @override
  @JsonKey()
  final String? failure;

  @override
  String toString() {
    return 'ChatState(isConnected: $isConnected, isLoadingConversations: $isLoadingConversations, isLoadingMessages: $isLoadingMessages, conversations: $conversations, communities: $communities, isLoadingCommunities: $isLoadingCommunities, joinRequests: $joinRequests, isLoadingRequests: $isLoadingRequests, messages: $messages, currentConversationId: $currentConversationId, failure: $failure)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatStateImpl &&
            (identical(other.isConnected, isConnected) ||
                other.isConnected == isConnected) &&
            (identical(other.isLoadingConversations, isLoadingConversations) ||
                other.isLoadingConversations == isLoadingConversations) &&
            (identical(other.isLoadingMessages, isLoadingMessages) ||
                other.isLoadingMessages == isLoadingMessages) &&
            const DeepCollectionEquality()
                .equals(other._conversations, _conversations) &&
            const DeepCollectionEquality()
                .equals(other._communities, _communities) &&
            (identical(other.isLoadingCommunities, isLoadingCommunities) ||
                other.isLoadingCommunities == isLoadingCommunities) &&
            const DeepCollectionEquality()
                .equals(other._joinRequests, _joinRequests) &&
            (identical(other.isLoadingRequests, isLoadingRequests) ||
                other.isLoadingRequests == isLoadingRequests) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.currentConversationId, currentConversationId) ||
                other.currentConversationId == currentConversationId) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isConnected,
      isLoadingConversations,
      isLoadingMessages,
      const DeepCollectionEquality().hash(_conversations),
      const DeepCollectionEquality().hash(_communities),
      isLoadingCommunities,
      const DeepCollectionEquality().hash(_joinRequests),
      isLoadingRequests,
      const DeepCollectionEquality().hash(_messages),
      currentConversationId,
      failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatStateImplCopyWith<_$ChatStateImpl> get copyWith =>
      __$$ChatStateImplCopyWithImpl<_$ChatStateImpl>(this, _$identity);
}

abstract class _ChatState implements ChatState {
  const factory _ChatState(
      {final bool isConnected,
      final bool isLoadingConversations,
      final bool isLoadingMessages,
      final List<Conversation> conversations,
      final List<Conversation> communities,
      final bool isLoadingCommunities,
      final List<JoinRequest> joinRequests,
      final bool isLoadingRequests,
      final List<Message> messages,
      final int? currentConversationId,
      final String? failure}) = _$ChatStateImpl;

  @override
  bool get isConnected;
  @override
  bool get isLoadingConversations;
  @override
  bool get isLoadingMessages;
  @override
  List<Conversation> get conversations;
  @override
  List<Conversation> get communities;
  @override
  bool get isLoadingCommunities;
  @override
  List<JoinRequest> get joinRequests;
  @override
  bool get isLoadingRequests;
  @override
  List<Message> get messages;
  @override
  int? get currentConversationId;
  @override
  String? get failure;
  @override
  @JsonKey(ignore: true)
  _$$ChatStateImplCopyWith<_$ChatStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
