// dart format width=80
part of 'message.dart';

// ignore_for_file: type=lint
final class Message
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const Message.fromTrusted({
    required this.id,
    required this.senderId,
    required this.recipientId,
    required this.subject,
    required this.body,
    required this.sentAt,
    required this.state,
  });

  final String id;

  final String senderId;

  final String recipientId;

  final String subject;

  final String body;

  final int sentAt;

  final MessageDeliveryState state;

  static const MessageLenses lenses = MessageLenses();

  static const ZorphySingleKeyDescriptor<Message> descriptor =
      _MessageDescriptor._();

  static const String idPointer = '/id';

  static const String senderIdPointer = '/senderId';

  static const String recipientIdPointer = '/recipientId';

  static const String subjectPointer = '/subject';

  static const String bodyPointer = '/body';

  static const String sentAtPointer = '/sentAt';

  static const String statePointer = '/state';

  MessageCopyWith get copyWith => _MessageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Message &&
        this.id == other.id &&
        this.senderId == other.senderId &&
        this.recipientId == other.recipientId &&
        this.subject == other.subject &&
        this.body == other.body &&
        this.sentAt == other.sentAt &&
        this.state == other.state;
  }

  @override
  int get hashCode =>
      Object.hashAll([id, senderId, recipientId, subject, body, sentAt, state]);

  @override
  String toString() =>
      'Message(id: ${id}, senderId: ${senderId}, recipientId: ${recipientId}, subject: ${subject}, body: ${body}, sentAt: ${sentAt}, state: ${state})';

  String get principalKey => id;

  static ZorphyBoundaryResult<Message> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<Message>(
        targetType: 'Message',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'id',
          'senderId',
          'recipientId',
          'subject',
          'body',
          'sentAt',
          'state',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_senderId = rawMap['senderId'];
    final String? _senderId = _boundaryAs<String>(
      raw_senderId,
      senderIdPointer,
      violations,
    );
    final Object? raw_recipientId = rawMap['recipientId'];
    final String? _recipientId = _boundaryAs<String>(
      raw_recipientId,
      recipientIdPointer,
      violations,
    );
    final Object? raw_subject = rawMap['subject'];
    final String? _subject = _boundaryAs<String>(
      raw_subject,
      subjectPointer,
      violations,
    );
    final Object? raw_body = rawMap['body'];
    final String? _body = _boundaryAs<String>(
      raw_body,
      bodyPointer,
      violations,
    );
    final Object? raw_sentAt = rawMap['sentAt'];
    final int? _sentAt = _boundaryAs<int>(
      raw_sentAt,
      sentAtPointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    final MessageDeliveryState? _state =
        ZorphyPatchWire.enumByName<MessageDeliveryState>(
          MessageDeliveryState.values,
          raw_state,
          statePointer,
          violations,
        );
    if (violations.isNotEmpty) {
      return BoundaryErr<Message>(
        targetType: 'Message',
        violations: violations,
      );
    }
    return BoundaryOk<Message>(
      Message.fromTrusted(
        id: _id!,
        senderId: _senderId!,
        recipientId: _recipientId!,
        subject: _subject!,
        body: _body!,
        sentAt: _sentAt!,
        state: _state!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Message',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['senderId'] = this.senderId;
    map['recipientId'] = this.recipientId;
    map['subject'] = this.subject;
    map['body'] = this.body;
    map['sentAt'] = this.sentAt;
    map['state'] = this.state.name;
    return map;
  }

  static ZorphyBoundaryResult<Message> fromJson(Map<String, dynamic> json) {
    return Message.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Message].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Message, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<Message, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      senderIdPointer => ZorphyLens<Message, Object?>(
        path: senderIdPointer,
        get: (root) => root.senderId,
        set: (root, value) => root.copyWith(senderId: value as String),
      ),
      recipientIdPointer => ZorphyLens<Message, Object?>(
        path: recipientIdPointer,
        get: (root) => root.recipientId,
        set: (root, value) => root.copyWith(recipientId: value as String),
      ),
      subjectPointer => ZorphyLens<Message, Object?>(
        path: subjectPointer,
        get: (root) => root.subject,
        set: (root, value) => root.copyWith(subject: value as String),
      ),
      bodyPointer => ZorphyLens<Message, Object?>(
        path: bodyPointer,
        get: (root) => root.body,
        set: (root, value) => root.copyWith(body: value as String),
      ),
      sentAtPointer => ZorphyLens<Message, Object?>(
        path: sentAtPointer,
        get: (root) => root.sentAt,
        set: (root, value) => root.copyWith(sentAt: value as int),
      ),
      statePointer => ZorphyLens<Message, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) =>
            root.copyWith(state: value as MessageDeliveryState),
      ),
      _ => null,
    };
  }
}

abstract interface class MessageCopyWith {
  Message call({
    String? id,
    String? senderId,
    String? recipientId,
    String? subject,
    String? body,
    int? sentAt,
    MessageDeliveryState? state,
  });
}

final class _MessageCopyWith implements MessageCopyWith {
  const _MessageCopyWith(this._value);

  final Message _value;

  @override
  Message call({
    Object? id,
    Object? senderId,
    Object? recipientId,
    Object? subject,
    Object? body,
    Object? sentAt,
    Object? state,
  }) {
    _value;
    return Message.fromTrusted(
      id: id == null ? _value.id : id as String,
      senderId: senderId == null ? _value.senderId : senderId as String,
      recipientId: recipientId == null
          ? _value.recipientId
          : recipientId as String,
      subject: subject == null ? _value.subject : subject as String,
      body: body == null ? _value.body : body as String,
      sentAt: sentAt == null ? _value.sentAt : sentAt as int,
      state: state == null ? _value.state : state as MessageDeliveryState,
    );
  }
}

final class MessagePatch implements ZorphyPatch<Message> {
  MessagePatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String> senderId = const PatchValue.unchanged(),
    PatchValue<String> recipientId = const PatchValue.unchanged(),
    PatchValue<String> subject = const PatchValue.unchanged(),
    PatchValue<String> body = const PatchValue.unchanged(),
    PatchValue<int> sentAt = const PatchValue.unchanged(),
    PatchValue<MessageDeliveryState> state = const PatchValue.unchanged(),
  }) : id = id,
       senderId = senderId,
       recipientId = recipientId,
       subject = subject,
       body = body,
       sentAt = sentAt,
       state = state;

  final PatchValue<String> id;

  final PatchValue<String> senderId;

  final PatchValue<String> recipientId;

  final PatchValue<String> subject;

  final PatchValue<String> body;

  final PatchValue<int> sentAt;

  final PatchValue<MessageDeliveryState> state;

  MessagePatch withId(String value) {
    return MessagePatch(
      id: PatchValue.set(value),
      senderId: this.senderId,
      recipientId: this.recipientId,
      subject: this.subject,
      body: this.body,
      sentAt: this.sentAt,
      state: this.state,
    );
  }

  MessagePatch withSenderId(String value) {
    return MessagePatch(
      id: this.id,
      senderId: PatchValue.set(value),
      recipientId: this.recipientId,
      subject: this.subject,
      body: this.body,
      sentAt: this.sentAt,
      state: this.state,
    );
  }

  MessagePatch withRecipientId(String value) {
    return MessagePatch(
      id: this.id,
      senderId: this.senderId,
      recipientId: PatchValue.set(value),
      subject: this.subject,
      body: this.body,
      sentAt: this.sentAt,
      state: this.state,
    );
  }

  MessagePatch withSubject(String value) {
    return MessagePatch(
      id: this.id,
      senderId: this.senderId,
      recipientId: this.recipientId,
      subject: PatchValue.set(value),
      body: this.body,
      sentAt: this.sentAt,
      state: this.state,
    );
  }

  MessagePatch withBody(String value) {
    return MessagePatch(
      id: this.id,
      senderId: this.senderId,
      recipientId: this.recipientId,
      subject: this.subject,
      body: PatchValue.set(value),
      sentAt: this.sentAt,
      state: this.state,
    );
  }

  MessagePatch withSentAt(int value) {
    return MessagePatch(
      id: this.id,
      senderId: this.senderId,
      recipientId: this.recipientId,
      subject: this.subject,
      body: this.body,
      sentAt: PatchValue.set(value),
      state: this.state,
    );
  }

  MessagePatch withState(MessageDeliveryState value) {
    return MessagePatch(
      id: this.id,
      senderId: this.senderId,
      recipientId: this.recipientId,
      subject: this.subject,
      body: this.body,
      sentAt: this.sentAt,
      state: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged &&
        senderId.isUnchanged &&
        recipientId.isUnchanged &&
        subject.isUnchanged &&
        body.isUnchanged &&
        sentAt.isUnchanged &&
        state.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.id.changedPaths) {
      paths.add(
        pointer.isEmpty ? Message.idPointer : '${Message.idPointer}$pointer',
      );
    }
    for (final pointer in this.senderId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Message.senderIdPointer
            : '${Message.senderIdPointer}$pointer',
      );
    }
    for (final pointer in this.recipientId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Message.recipientIdPointer
            : '${Message.recipientIdPointer}$pointer',
      );
    }
    for (final pointer in this.subject.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Message.subjectPointer
            : '${Message.subjectPointer}$pointer',
      );
    }
    for (final pointer in this.body.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Message.bodyPointer
            : '${Message.bodyPointer}$pointer',
      );
    }
    for (final pointer in this.sentAt.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Message.sentAtPointer
            : '${Message.sentAtPointer}$pointer',
      );
    }
    for (final pointer in this.state.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Message.statePointer
            : '${Message.statePointer}$pointer',
      );
    }
    return paths;
  }

  @override
  Message apply(covariant Message target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      senderId: this.senderId.isUnchanged
          ? target.senderId
          : this.senderId.valueOrNull,
      recipientId: this.recipientId.isUnchanged
          ? target.recipientId
          : this.recipientId.valueOrNull,
      subject: this.subject.isUnchanged
          ? target.subject
          : this.subject.valueOrNull,
      body: this.body.isUnchanged ? target.body : this.body.valueOrNull,
      sentAt: this.sentAt.isUnchanged ? target.sentAt : this.sentAt.valueOrNull,
      state: this.state.isUnchanged ? target.state : this.state.valueOrNull,
    );
  }

  @override
  MessagePatch compose(ZorphyPatch<Message> next) {
    if (next.isEmpty) return this;
    if (next is! MessagePatch) {
      throw ArgumentError.value(
        next,
        'next',
        'MessagePatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return MessagePatch(
      id: next.id.isUnchanged ? this.id : next.id,
      senderId: next.senderId.isUnchanged ? this.senderId : next.senderId,
      recipientId: next.recipientId.isUnchanged
          ? this.recipientId
          : next.recipientId,
      subject: next.subject.isUnchanged ? this.subject : next.subject,
      body: next.body.isUnchanged ? this.body : next.body,
      sentAt: next.sentAt.isUnchanged ? this.sentAt : next.sentAt,
      state: next.state.isUnchanged ? this.state : next.state,
    );
  }

  @override
  MessagePatch invert(Message before) {
    return MessagePatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      senderId: this.senderId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.senderId),
      recipientId: this.recipientId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.recipientId),
      subject: this.subject.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.subject),
      body: this.body.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.body),
      sentAt: this.sentAt.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.sentAt),
      state: this.state.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.state),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.senderId.isSet) wire['senderId'] = this.senderId.valueOrNull;
    if (this.recipientId.isSet)
      wire['recipientId'] = this.recipientId.valueOrNull;
    if (this.subject.isSet) wire['subject'] = this.subject.valueOrNull;
    if (this.body.isSet) wire['body'] = this.body.valueOrNull;
    if (this.sentAt.isSet) wire['sentAt'] = this.sentAt.valueOrNull;
    if (this.state.isSet)
      wire['state'] = this.state.valueOrNull == null
          ? null
          : EnumName(this.state.valueOrNull!).name;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'Message',
      'patchKind': 'Message',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static MessagePatch diff(Message previous, Message next) {
    if (identical(previous, next)) return MessagePatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_senderId = previous.senderId != next.senderId
        ? PatchValue<String>.set(next.senderId)
        : const PatchValue<String>.unchanged();
    final patch_recipientId = previous.recipientId != next.recipientId
        ? PatchValue<String>.set(next.recipientId)
        : const PatchValue<String>.unchanged();
    final patch_subject = previous.subject != next.subject
        ? PatchValue<String>.set(next.subject)
        : const PatchValue<String>.unchanged();
    final patch_body = previous.body != next.body
        ? PatchValue<String>.set(next.body)
        : const PatchValue<String>.unchanged();
    final patch_sentAt = previous.sentAt != next.sentAt
        ? PatchValue<int>.set(next.sentAt)
        : const PatchValue<int>.unchanged();
    final patch_state = previous.state != next.state
        ? PatchValue<MessageDeliveryState>.set(next.state)
        : const PatchValue<MessageDeliveryState>.unchanged();
    return MessagePatch(
      id: patch_id,
      senderId: patch_senderId,
      recipientId: patch_recipientId,
      subject: patch_subject,
      body: patch_body,
      sentAt: patch_sentAt,
      state: patch_state,
    );
  }

  static ZorphyBoundaryResult<MessagePatch> fromWire(Map<String, Object?> raw) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? idValue;
    if (ops != null && ops.containsKey('id')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['id'],
        '$prefix/id',
        violations,
      );
      idValue = (() {
        final idDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/id',
          violations,
        );
        return idDecoded == null ? null : PatchValue<String>.set(idDecoded);
      })();
    }
    PatchValue<String>? senderIdValue;
    if (ops != null && ops.containsKey('senderId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['senderId'],
        '$prefix/senderId',
        violations,
      );
      senderIdValue = (() {
        final senderIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/senderId',
          violations,
        );
        return senderIdDecoded == null
            ? null
            : PatchValue<String>.set(senderIdDecoded);
      })();
    }
    PatchValue<String>? recipientIdValue;
    if (ops != null && ops.containsKey('recipientId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['recipientId'],
        '$prefix/recipientId',
        violations,
      );
      recipientIdValue = (() {
        final recipientIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/recipientId',
          violations,
        );
        return recipientIdDecoded == null
            ? null
            : PatchValue<String>.set(recipientIdDecoded);
      })();
    }
    PatchValue<String>? subjectValue;
    if (ops != null && ops.containsKey('subject')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['subject'],
        '$prefix/subject',
        violations,
      );
      subjectValue = (() {
        final subjectDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/subject',
          violations,
        );
        return subjectDecoded == null
            ? null
            : PatchValue<String>.set(subjectDecoded);
      })();
    }
    PatchValue<String>? bodyValue;
    if (ops != null && ops.containsKey('body')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['body'],
        '$prefix/body',
        violations,
      );
      bodyValue = (() {
        final bodyDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/body',
          violations,
        );
        return bodyDecoded == null ? null : PatchValue<String>.set(bodyDecoded);
      })();
    }
    PatchValue<int>? sentAtValue;
    if (ops != null && ops.containsKey('sentAt')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['sentAt'],
        '$prefix/sentAt',
        violations,
      );
      sentAtValue = (() {
        final sentAtDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/sentAt',
          violations,
        );
        return sentAtDecoded == null
            ? null
            : PatchValue<int>.set(sentAtDecoded);
      })();
    }
    PatchValue<MessageDeliveryState>? stateValue;
    if (ops != null && ops.containsKey('state')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['state'],
        '$prefix/state',
        violations,
      );
      stateValue = (() {
        final stateDecoded = ZorphyPatchWire.enumByName<MessageDeliveryState>(
          MessageDeliveryState.values,
          rawValue,
          '$prefix/state',
          violations,
        );
        return stateDecoded == null
            ? null
            : PatchValue<MessageDeliveryState>.set(stateDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<MessagePatch>(
        targetType: 'MessagePatch',
        violations: violations,
      );
    }
    return BoundaryOk<MessagePatch>(
      MessagePatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        senderId: senderIdValue ?? const PatchValue<String>.unchanged(),
        recipientId: recipientIdValue ?? const PatchValue<String>.unchanged(),
        subject: subjectValue ?? const PatchValue<String>.unchanged(),
        body: bodyValue ?? const PatchValue<String>.unchanged(),
        sentAt: sentAtValue ?? const PatchValue<int>.unchanged(),
        state: stateValue ?? const PatchValue<MessageDeliveryState>.unchanged(),
      ),
    );
  }
}

class MessageMockData {
  MessageMockData._();

  static Message single({int seed = 0, int depth = 0}) {
    return Message.fromTrusted(
      id: 'id-${seed}',
      senderId: 'senderid-${seed}',
      recipientId: 'recipientid-${seed}',
      subject: 'subject-${seed}',
      body: 'body-${seed}',
      sentAt: seed % 97 + 603,
      state: MessageDeliveryState
          .values[seed % MessageDeliveryState.values.length],
    );
  }

  static Message? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Message> list({int count = 10}) {
    return List<Message>.generate(count, (index) => single(seed: index));
  }

  static MessagePatch samplePatch() {
    var patch = MessagePatch();
    patch = patch.withId('id-${0}');
    patch = patch.withSenderId('senderid-${0}');
    patch = patch.withRecipientId('recipientid-${0}');
    patch = patch.withSubject('subject-${0}');
    patch = patch.withBody('body-${0}');
    patch = patch.withSentAt(0 % 97 + 603);
    patch = patch.withState(
      MessageDeliveryState.values[0 % MessageDeliveryState.values.length],
    );
    return patch;
  }
}

class MessageWireFixtures {
  MessageWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return MessageMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('senderId'));
    maps.add(Map<String, Object?>.of(base)..['senderId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('recipientId'));
    maps.add(Map<String, Object?>.of(base)..['recipientId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('subject'));
    maps.add(Map<String, Object?>.of(base)..['subject'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('body'));
    maps.add(Map<String, Object?>.of(base)..['body'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('sentAt'));
    maps.add(Map<String, Object?>.of(base)..['sentAt'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..remove('state'));
    return maps;
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [Message] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Message.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class MessageLenses {
  const MessageLenses();

  ZorphyLens<Message, String> get id => const ZorphyLens<Message, String>(
    path: Message.idPointer,
    get: _getId,
    set: _setId,
  );

  static String _getId(Message root) => root.id;

  static Message _setId(Message root, String value) => root.copyWith(id: value);

  ZorphyLens<Message, String> get senderId => const ZorphyLens<Message, String>(
    path: Message.senderIdPointer,
    get: _getSenderId,
    set: _setSenderId,
  );

  static String _getSenderId(Message root) => root.senderId;

  static Message _setSenderId(Message root, String value) =>
      root.copyWith(senderId: value);

  ZorphyLens<Message, String> get recipientId =>
      const ZorphyLens<Message, String>(
        path: Message.recipientIdPointer,
        get: _getRecipientId,
        set: _setRecipientId,
      );

  static String _getRecipientId(Message root) => root.recipientId;

  static Message _setRecipientId(Message root, String value) =>
      root.copyWith(recipientId: value);

  ZorphyLens<Message, String> get subject => const ZorphyLens<Message, String>(
    path: Message.subjectPointer,
    get: _getSubject,
    set: _setSubject,
  );

  static String _getSubject(Message root) => root.subject;

  static Message _setSubject(Message root, String value) =>
      root.copyWith(subject: value);

  ZorphyLens<Message, String> get body => const ZorphyLens<Message, String>(
    path: Message.bodyPointer,
    get: _getBody,
    set: _setBody,
  );

  static String _getBody(Message root) => root.body;

  static Message _setBody(Message root, String value) =>
      root.copyWith(body: value);

  ZorphyLens<Message, int> get sentAt => const ZorphyLens<Message, int>(
    path: Message.sentAtPointer,
    get: _getSentAt,
    set: _setSentAt,
  );

  static int _getSentAt(Message root) => root.sentAt;

  static Message _setSentAt(Message root, int value) =>
      root.copyWith(sentAt: value);

  ZorphyLens<Message, MessageDeliveryState> get state =>
      const ZorphyLens<Message, MessageDeliveryState>(
        path: Message.statePointer,
        get: _getState,
        set: _setState,
      );

  static MessageDeliveryState _getState(Message root) => root.state;

  static Message _setState(Message root, MessageDeliveryState value) =>
      root.copyWith(state: value);
}

/// Typed field descriptors over [Message] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `MessageFields.all`.
abstract final class MessageFields {
  static const ZorphyField<Message, String> id = ZorphyField<Message, String>(
    name: 'id',
    jsonKey: 'id',
    pointer: Message.idPointer,
    get: _getId,
    set: _setId,
  );

  static const ZorphyField<Message, String> senderId =
      ZorphyField<Message, String>(
        name: 'senderId',
        jsonKey: 'senderId',
        pointer: Message.senderIdPointer,
        get: _getSenderId,
        set: _setSenderId,
      );

  static const ZorphyField<Message, String> recipientId =
      ZorphyField<Message, String>(
        name: 'recipientId',
        jsonKey: 'recipientId',
        pointer: Message.recipientIdPointer,
        get: _getRecipientId,
        set: _setRecipientId,
      );

  static const ZorphyField<Message, String> subject =
      ZorphyField<Message, String>(
        name: 'subject',
        jsonKey: 'subject',
        pointer: Message.subjectPointer,
        get: _getSubject,
        set: _setSubject,
      );

  static const ZorphyField<Message, String> body = ZorphyField<Message, String>(
    name: 'body',
    jsonKey: 'body',
    pointer: Message.bodyPointer,
    get: _getBody,
    set: _setBody,
  );

  static const ZorphyField<Message, int> sentAt = ZorphyField<Message, int>(
    name: 'sentAt',
    jsonKey: 'sentAt',
    pointer: Message.sentAtPointer,
    get: _getSentAt,
    set: _setSentAt,
  );

  static const ZorphyField<Message, MessageDeliveryState> state =
      ZorphyField<Message, MessageDeliveryState>(
        name: 'state',
        jsonKey: 'state',
        pointer: Message.statePointer,
        get: _getState,
        set: _setState,
      );

  static final List<ZorphyField<Message, Object?>> all = List.unmodifiable([
    id.asObject,
    senderId.asObject,
    recipientId.asObject,
    subject.asObject,
    body.asObject,
    sentAt.asObject,
    state.asObject,
  ]);

  static String _getId(Message root) => root.id;

  static Message _setId(Message root, String value) => root.copyWith(id: value);

  static String _getSenderId(Message root) => root.senderId;

  static Message _setSenderId(Message root, String value) =>
      root.copyWith(senderId: value);

  static String _getRecipientId(Message root) => root.recipientId;

  static Message _setRecipientId(Message root, String value) =>
      root.copyWith(recipientId: value);

  static String _getSubject(Message root) => root.subject;

  static Message _setSubject(Message root, String value) =>
      root.copyWith(subject: value);

  static String _getBody(Message root) => root.body;

  static Message _setBody(Message root, String value) =>
      root.copyWith(body: value);

  static int _getSentAt(Message root) => root.sentAt;

  static Message _setSentAt(Message root, int value) =>
      root.copyWith(sentAt: value);

  static MessageDeliveryState _getState(Message root) => root.state;

  static Message _setState(Message root, MessageDeliveryState value) =>
      root.copyWith(state: value);
}

/// The reflection-free descriptor for [Message] (issue #251).
final class _MessageDescriptor
    implements
        ZorphySingleKeyDescriptor<Message>,
        ZorphyPatchWireDecodable<Message>,
        ZorphyKeyMapDigestible<Message>,
        ZorphySingleKeyDigestible<Message> {
  const _MessageDescriptor._();

  String get typeName {
    return 'Message';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<Message, Object?>> get principalKeyFields {
    return [
      Field<Message, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<Message, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(Message entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(Message entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'Message',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(Message entity) {
    return _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(Object key) {
    if (key is! String) {
      throw ArgumentError.value(key, 'id', 'expected String');
    }
    return _keySegment('id', key);
  }

  Object? keyComponent(Message entity, String field) {
    switch (field) {
      case 'id':
        return entity.id;
    }
    return null;
  }

  ZorphyBoundaryResult<String> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['id'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: Message.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'Message',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<Message, Object?>> get fields {
    return [
      Field<Message, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<Message, Object?>(
        'senderId',
        (entity) => entity.senderId,
        (entity, value) => entity.copyWith(senderId: value as String),
      ),
      Field<Message, Object?>(
        'recipientId',
        (entity) => entity.recipientId,
        (entity, value) => entity.copyWith(recipientId: value as String),
      ),
      Field<Message, Object?>(
        'subject',
        (entity) => entity.subject,
        (entity, value) => entity.copyWith(subject: value as String),
      ),
      Field<Message, Object?>(
        'body',
        (entity) => entity.body,
        (entity, value) => entity.copyWith(body: value as String),
      ),
      Field<Message, Object?>(
        'sentAt',
        (entity) => entity.sentAt,
        (entity, value) => entity.copyWith(sentAt: value as int),
      ),
      Field<Message, Object?>(
        'state',
        (entity) => entity.state,
        (entity, value) =>
            entity.copyWith(state: value as MessageDeliveryState),
      ),
    ];
  }

  List<ZorphyIndex<Message>> get indexes {
    return const <ZorphyIndex<Message>>[];
  }

  ZorphyPatch<Message> diff(Message previous, Message next) {
    return MessagePatch.diff(previous, next);
  }

  Message applyPatch(Message entity, ZorphyPatch<Message> patch) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(Message entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<Message> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return Message.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<Message>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return MessagePatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<Message>>>(
          (value) => BoundaryOk<ZorphyPatch<Message>>(value),
          (error) => BoundaryErr<ZorphyPatch<Message>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(_keySegment('id', value)),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Object principalKeyOf(Message entity) {
    return entity.id;
  }

  Field<Message, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(ZorphyPatch<Message> a, ZorphyPatch<Message> b) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<Message> composePatches(
    ZorphyPatch<Message> base,
    ZorphyPatch<Message> next,
  ) {
    return base.compose(next);
  }
}
