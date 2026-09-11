// dart format width=80
// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint

part of 'message.dart';

// **************************************************************************
// ZorphyGenerator
// **************************************************************************

@JsonSerializable(explicitToJson: true, checked: true)
class Message {
  Message({
    required String this.id,
    required String this.senderId,
    required String this.recipientId,
    required String this.subject,
    required String this.body,
    required int this.sentAt,
    required MessageDeliveryState this.state,
  });

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

  final String id;

  final String senderId;

  final String recipientId;

  final String subject;

  final String body;

  final int sentAt;

  final MessageDeliveryState state;

  Message copyWith({
    String? id,
    String? senderId,
    String? recipientId,
    String? subject,
    String? body,
    int? sentAt,
    MessageDeliveryState? state,
  }) {
    return Message(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      recipientId: recipientId ?? this.recipientId,
      subject: subject ?? this.subject,
      body: body ?? this.body,
      sentAt: sentAt ?? this.sentAt,
      state: state ?? this.state,
    );
  }

  /// Returns a copy of this entity with [field] set to [value].
  ///
  /// Delegates to [copyWith]: the receiver is never mutated and a
  /// null [value] keeps the current field value.
  Message copyWithField<T>(Field<Message, T> field, T value) {
    switch (field.name) {
      case 'id':
        return copyWith(id: value as String);
      case 'senderId':
        return copyWith(senderId: value as String);
      case 'recipientId':
        return copyWith(recipientId: value as String);
      case 'subject':
        return copyWith(subject: value as String);
      case 'body':
        return copyWith(body: value as String);
      case 'sentAt':
        return copyWith(sentAt: value as int);
      case 'state':
        return copyWith(state: value as MessageDeliveryState);
      default:
        throw ArgumentError.value(
          field.name,
          'field',
          'Message has no settable field with this name',
        );
    }
  }

  Message copyWithMessage({
    String? id,
    String? senderId,
    String? recipientId,
    String? subject,
    String? body,
    int? sentAt,
    MessageDeliveryState? state,
  }) {
    return copyWith(
      id: id,
      senderId: senderId,
      recipientId: recipientId,
      subject: subject,
      body: body,
      sentAt: sentAt,
      state: state,
    );
  }

  Message patchWithMessage([MessagePatch? patchInput]) {
    final _patcher = patchInput ?? MessagePatch();
    final _patchMap = _patcher.patchMap;
    return Message(
      id: _patchMap.containsKey(Message$.id)
          ? ((_patchMap[Message$.id] is Function)
                    ? _patchMap[Message$.id](this.id)
                    : (_patchMap[Message$.id] is Patch)
                    ? _patchMap[Message$.id].applyTo(this.id)
                    : _patchMap[Message$.id])
                as String
          : this.id,
      senderId: _patchMap.containsKey(Message$.senderId)
          ? ((_patchMap[Message$.senderId] is Function)
                    ? _patchMap[Message$.senderId](this.senderId)
                    : (_patchMap[Message$.senderId] is Patch)
                    ? _patchMap[Message$.senderId].applyTo(this.senderId)
                    : _patchMap[Message$.senderId])
                as String
          : this.senderId,
      recipientId: _patchMap.containsKey(Message$.recipientId)
          ? ((_patchMap[Message$.recipientId] is Function)
                    ? _patchMap[Message$.recipientId](this.recipientId)
                    : (_patchMap[Message$.recipientId] is Patch)
                    ? _patchMap[Message$.recipientId].applyTo(this.recipientId)
                    : _patchMap[Message$.recipientId])
                as String
          : this.recipientId,
      subject: _patchMap.containsKey(Message$.subject)
          ? ((_patchMap[Message$.subject] is Function)
                    ? _patchMap[Message$.subject](this.subject)
                    : (_patchMap[Message$.subject] is Patch)
                    ? _patchMap[Message$.subject].applyTo(this.subject)
                    : _patchMap[Message$.subject])
                as String
          : this.subject,
      body: _patchMap.containsKey(Message$.body)
          ? ((_patchMap[Message$.body] is Function)
                    ? _patchMap[Message$.body](this.body)
                    : (_patchMap[Message$.body] is Patch)
                    ? _patchMap[Message$.body].applyTo(this.body)
                    : _patchMap[Message$.body])
                as String
          : this.body,
      sentAt: _patchMap.containsKey(Message$.sentAt)
          ? ((_patchMap[Message$.sentAt] is Function)
                    ? _patchMap[Message$.sentAt](this.sentAt)
                    : (_patchMap[Message$.sentAt] is Patch)
                    ? _patchMap[Message$.sentAt].applyTo(this.sentAt)
                    : _patchMap[Message$.sentAt])
                as int
          : this.sentAt,
      state: _patchMap.containsKey(Message$.state)
          ? ((_patchMap[Message$.state] is Function)
                    ? _patchMap[Message$.state](this.state)
                    : (_patchMap[Message$.state] is Patch)
                    ? _patchMap[Message$.state].applyTo(this.state)
                    : _patchMap[Message$.state])
                as MessageDeliveryState
          : this.state,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Message &&
        id == other.id &&
        senderId == other.senderId &&
        recipientId == other.recipientId &&
        subject == other.subject &&
        body == other.body &&
        sentAt == other.sentAt &&
        state == other.state;
  }

  @override
  int get hashCode {
    return Object.hash(
      this.id,
      this.senderId,
      this.recipientId,
      this.subject,
      this.body,
      this.sentAt,
      this.state,
    );
  }

  @override
  String toString() {
    return 'Message(' +
        'id: ${id}' +
        ', ' +
        'senderId: ${senderId}' +
        ', ' +
        'recipientId: ${recipientId}' +
        ', ' +
        'subject: ${subject}' +
        ', ' +
        'body: ${body}' +
        ', ' +
        'sentAt: ${sentAt}' +
        ', ' +
        'state: ${state})';
  }

  Map<String, dynamic> toJsonLean() {
    final Map<String, dynamic> data = _$MessageToJson(this);
    _sanitizeJson(data);
    return data;
  }

  dynamic _sanitizeJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      json.remove('__typename');
      return json..forEach((key, value) {
        json[key] = _sanitizeJson(value);
      });
    } else if (json is List) {
      return json.map((e) => _sanitizeJson(e)).toList();
    }
    return json;
  }
}

extension MessagePropertyHelpers on Message {
  bool get hasId {
    return this.id.isNotEmpty;
  }

  bool get noId {
    return this.id.isEmpty;
  }

  bool get hasSenderId {
    return this.senderId.isNotEmpty;
  }

  bool get noSenderId {
    return this.senderId.isEmpty;
  }

  bool get hasRecipientId {
    return this.recipientId.isNotEmpty;
  }

  bool get noRecipientId {
    return this.recipientId.isEmpty;
  }

  bool get hasSubject {
    return this.subject.isNotEmpty;
  }

  bool get noSubject {
    return this.subject.isEmpty;
  }

  bool get hasBody {
    return this.body.isNotEmpty;
  }

  bool get noBody {
    return this.body.isEmpty;
  }

  bool get isStateQueued {
    return this.state == MessageDeliveryState.queued;
  }

  bool get isStateSending {
    return this.state == MessageDeliveryState.sending;
  }

  bool get isStateSent {
    return this.state == MessageDeliveryState.sent;
  }

  bool get isStateDelivered {
    return this.state == MessageDeliveryState.delivered;
  }

  bool get isStateRead {
    return this.state == MessageDeliveryState.read;
  }

  bool get isStateFailed {
    return this.state == MessageDeliveryState.failed;
  }

  bool get isStateCancelled {
    return this.state == MessageDeliveryState.cancelled;
  }
}

extension MessageSerialization on Message {
  Map<String, dynamic> toJson() {
    return _$MessageToJson(this);
  }
}

enum Message$ { id, senderId, recipientId, subject, body, sentAt, state }

class MessagePatch extends PatchBase<Message, Message$> {
  Message applyTo(Message entity) {
    return entity.patchWithMessage(this);
  }

  MessagePatch withId(String? value) {
    patchMap[Message$.id] = value;
    return this;
  }

  MessagePatch withSenderId(String? value) {
    patchMap[Message$.senderId] = value;
    return this;
  }

  MessagePatch withRecipientId(String? value) {
    patchMap[Message$.recipientId] = value;
    return this;
  }

  MessagePatch withSubject(String? value) {
    patchMap[Message$.subject] = value;
    return this;
  }

  MessagePatch withBody(String? value) {
    patchMap[Message$.body] = value;
    return this;
  }

  MessagePatch withSentAt(int? value) {
    patchMap[Message$.sentAt] = value;
    return this;
  }

  MessagePatch withState(MessageDeliveryState? value) {
    patchMap[Message$.state] = value;
    return this;
  }
}

/// Field descriptors for [Message] query construction
abstract final class MessageFields {
  static const id = Field<Message, String>('id', _$id);

  static const senderId = Field<Message, String>('senderId', _$senderId);

  static const recipientId = Field<Message, String>(
    'recipientId',
    _$recipientId,
  );

  static const subject = Field<Message, String>('subject', _$subject);

  static const body = Field<Message, String>('body', _$body);

  static const sentAt = Field<Message, int>('sentAt', _$sentAt);

  static const state = Field<Message, MessageDeliveryState>('state', _$state);

  static String _$id(Message e) {
    return e.id;
  }

  static String _$senderId(Message e) {
    return e.senderId;
  }

  static String _$recipientId(Message e) {
    return e.recipientId;
  }

  static String _$subject(Message e) {
    return e.subject;
  }

  static String _$body(Message e) {
    return e.body;
  }

  static int _$sentAt(Message e) {
    return e.sentAt;
  }

  static MessageDeliveryState _$state(Message e) {
    return e.state;
  }
}

extension MessageCompareE on Message {
  Map<String, dynamic> compareToMessage(Message other) {
    final Map<String, dynamic> diff = {};

    if (id != other.id) {
      diff['id'] = () => other.id;
    }

    if (senderId != other.senderId) {
      diff['senderId'] = () => other.senderId;
    }

    if (recipientId != other.recipientId) {
      diff['recipientId'] = () => other.recipientId;
    }

    if (subject != other.subject) {
      diff['subject'] = () => other.subject;
    }

    if (body != other.body) {
      diff['body'] = () => other.body;
    }

    if (sentAt != other.sentAt) {
      diff['sentAt'] = () => other.sentAt;
    }

    if (state != other.state) {
      diff['state'] = () => other.state;
    }
    return diff;
  }
}
