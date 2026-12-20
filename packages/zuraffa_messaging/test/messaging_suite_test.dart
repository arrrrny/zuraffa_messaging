import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Spec `001-messaging-port` — additive gap coverage over the untested
/// surface: outbound defaults, id sequencing, field mapping, typed failure
/// surfacing, unmodifiable history/channels, prefix-based receipt routing,
/// module identity, delivery-state vocabulary, and entity contracts.
/// The shipped suite (`test/messaging_test.dart`) is untouched.
void main() {
  final context = ZfaContext.root();

  group('OutboundMessage defaults (FR-001)', () {
    test('U1: OutboundMessage is const-constructible with subject/metadata '
        'defaults', () {
      const message = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'Code 1234',
      );

      expect(message.subject, isEmpty);
      expect(message.metadata, isEmpty);
      expect(message.senderId, 'app');
      expect(message.recipientId, '+15550001111');
      expect(message.body, 'Code 1234');
    });
  });

  group('InMemoryTransport contracts (FR-002, FR-003)', () {
    test('U2: ids follow the deterministic per-instance sequence '
        'msg-<channel>-0, -1, … in send order', () async {
      final transport = InMemoryTransport('sms');

      final first = (await transport.send(_outbound(), context)).valueOrNull!;
      final second = (await transport.send(_outbound(), context)).valueOrNull!;

      expect(first.id, 'msg-sms-0');
      expect(second.id, 'msg-sms-1');
    });

    test('U3: the sent Message carries sender/recipient/subject verbatim '
        '(full field mapping)', () async {
      final transport = InMemoryTransport('push');

      final message = (await transport.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'device-9',
          subject: 'Alert',
          body: 'Server down',
        ),
        context,
      )).valueOrNull!;

      expect(message.senderId, 'app');
      expect(message.recipientId, 'device-9');
      expect(message.subject, 'Alert');
      expect(message.body, 'Server down');
      expect(message.state, MessageDeliveryState.sent);
      expect(message.sentAt, isPositive);
    });

    test('U4: acknowledge records every id and reports true '
        '(best-effort recorder)', () async {
      final transport = InMemoryTransport('email');

      expect(
        (await transport.acknowledge('whatever-1', context)).valueOrNull,
        isTrue,
      );
      expect(
        (await transport.acknowledge('whatever-2', context)).valueOrNull,
        isTrue,
      );
      expect(transport.acknowledged, ['whatever-1', 'whatever-2']);
    });
  });

  group('send surface — failures + identity (FR-004, FR-005)', () {
    test('U5: a transport\'s undeliverable failure surfaces as a typed '
        'NetworkFailure and the failed send never enters history', () async {
      final transport = InMemoryTransport('sms')
        ..blockedRecipients.add('dead-number');
      final messaging = MessagingService([transport]);

      final result = await messaging.send(
        'sms',
        _outbound(recipient: 'dead-number'),
        context,
      );
      expect(result.isErr, isTrue);
      expect(result.errorOrNull, isA<NetworkFailure>());
      expect(messaging.history(context).valueOrNull, isEmpty);
      expect(transport.sent, isEmpty);
    });

    test('U6: a transport\'s arbitrary (non-typed) error is normalized into '
        'a typed AppFailure at the boundary', () async {
      final boom = StateError('smtp gateway down');
      final messaging = MessagingService([
        ScriptedTransport('email', failure: AppFailure.from(boom)),
      ]);

      final result = await messaging.send('email', _outbound(), context);
      expect(result.isErr, isTrue);
      expect(result.errorOrNull, isA<UnexpectedFailure>());
      expect(result.errorOrNull!.message, contains('smtp gateway down'));
    });

    test('U7: send returns the same Message instance that entered the '
        'transport\'s record and the history', () async {
      final transport = InMemoryTransport('sms');
      final messaging = MessagingService([transport]);

      final returned = (await messaging.send(
        'sms',
        _outbound(),
        context,
      )).valueOrNull!;

      expect(identical(returned, transport.sent.single), isTrue);
      expect(
        identical(returned, messaging.history(context).valueOrNull!.single),
        isTrue,
      );
    });
  });

  group('history + channels snapshots (FR-006)', () {
    test('U8: history is an unmodifiable snapshot — external mutation throws '
        'and never leaks', () async {
      final messaging = MessagingService([InMemoryTransport('sms')]);
      await messaging.send('sms', _outbound(), context);

      final snapshot = messaging.history(context).valueOrNull!;
      await messaging.send(
        'sms',
        _outbound(recipient: 'c', body: 'second'),
        context,
      );

      expect(snapshot, hasLength(1));
      expect(messaging.history(context).valueOrNull, hasLength(2));
      expect(() => snapshot.add(snapshot.first), throwsUnsupportedError);
    });

    test('U9: channels is an unmodifiable snapshot of current registrations, '
        'stable under replacement', () async {
      final sms = InMemoryTransport('sms');
      final messaging = MessagingService([sms]);

      final snapshot = messaging.channels(context).valueOrNull!;
      messaging.register(InMemoryTransport('push'), context);
      messaging.register(InMemoryTransport('sms'), context);

      expect(
        snapshot.contains('push'),
        isFalse,
        reason: 'earlier snapshots do not observe later registrations',
      );
      expect(
        messaging.channels(context).valueOrNull,
        containsAll(['sms', 'push']),
      );
      expect(
        messaging.channels(context).valueOrNull,
        hasLength(2),
        reason: 'replacement keeps the channel set stable',
      );
    });
  });

  group('receipt routing (FR-007)', () {
    test('U10: a history id whose prefix matches no registered channel reads '
        'as unknown (markRead → false)', () async {
      final messaging = MessagingService([
        ScriptedTransport('email', result: _message(id: 'weird-1')),
      ]);
      await messaging.send('email', _outbound(), context);

      expect(
        (await messaging.markRead('weird-1', context)).valueOrNull,
        isFalse,
      );
      expect(
        (await messaging.markRead('msg-never-sent', context)).valueOrNull,
        isFalse,
      );
    });

    test(
      'U11: markRead routes by the msg-<channel>- prefix to the CURRENT '
      'transport — a replacement acknowledges its predecessor\'s ids',
      () async {
        final push = InMemoryTransport('push');
        final replaced = InMemoryTransport('sms');
        final replacement = InMemoryTransport('sms');
        final messaging = MessagingService([push, replaced]);

        final message = (await messaging.send(
          'sms',
          _outbound(),
          context,
        )).valueOrNull!;
        messaging.register(replacement, context);

        expect(
          (await messaging.markRead(message.id, context)).valueOrNull,
          isTrue,
        );
        expect(replacement.acknowledged, [message.id]);
        expect(replaced.acknowledged, isEmpty);
        expect(push.acknowledged, isEmpty);
      },
    );
  });

  group('composition root (FR-008)', () {
    test('U12: MessagingModule exposes one stable MessagingService instance '
        'and its id', () {
      final module = MessagingModule();

      expect(identical(module.service, module.service), isTrue);
      expect(module.id, 'zuraffa_messaging');
      expect(module.dependsOn, isEmpty);
    });
  });

  group('review-fix regressions (PR #4)', () {
    test('U15: a present-but-non-string record field answers '
        'invalid_platform_response naming the field', () async {
      final transport = BridgeTransport(
        'sms',
        _ScriptedBridge({
          'id': null,
          'senderId': 'a',
          'recipientId': 'b',
          'subject': '',
          'body': 'x',
          'sentAt': 0,
          'state': 'sent',
        }),
      );

      final result = await transport.send(_outbound(), context);

      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.code, 'invalid_platform_response');
      expect(result.errorOrNull!.message, contains('id'));
    });

    test(
      'U16: markRead routes by the longest matching channel prefix',
      () async {
        final sms = InMemoryTransport('sms');
        final smsOld = InMemoryTransport('sms-old');
        final messaging = MessagingService([sms, smsOld]);

        final message = (await messaging.send(
          'sms-old',
          _outbound(),
          context,
        )).valueOrNull!;
        expect(message.id, startsWith('msg-sms-old-'));

        expect(
          (await messaging.markRead(message.id, context)).valueOrNull,
          isTrue,
        );
        expect(smsOld.acknowledged, [message.id]);
        expect(sms.acknowledged, isEmpty);
      },
    );

    test('U17: platform(undeliverable) and undeliverable() agree on the '
        'network reason', () {
      final fromPlatform = MessagingFailures.platform(
        'undeliverable',
        'blocked',
      );
      final direct = MessagingFailures.undeliverable('r', 'blocked');

      expect(fromPlatform, isA<NetworkFailure>());
      expect(
        (fromPlatform as NetworkFailure).reason,
        (direct as NetworkFailure).reason,
      );
      expect(fromPlatform.vendorCode, 'undeliverable');
    });
  });

  group('entity contracts (FR-009)', () {
    test('U13: MessageDeliveryState exposes exactly the seven lifecycle '
        'states', () {
      expect(MessageDeliveryState.values.map((s) => s.name), [
        'queued',
        'sending',
        'sent',
        'delivered',
        'read',
        'failed',
        'cancelled',
      ]);
    });

    test('U14: Message round-trips toWire → fromJson preserving every field; '
        'copyWith replaces only given fields; equality is field-based', () {
      final message = _message(id: 'msg-sms-0');

      final back = Message.fromJson(message.toWire()).getOrThrow();
      expect(back.id, 'msg-sms-0');
      expect(back.senderId, 'app');
      expect(back.recipientId, '+15550001111');
      expect(back.subject, 'Alert');
      expect(back.body, 'Server down');
      expect(back.sentAt, 1_000_000);
      expect(back.state, MessageDeliveryState.sent);

      final delivered = message.copyWith(state: MessageDeliveryState.delivered);
      expect(delivered.state, MessageDeliveryState.delivered);
      expect(delivered.id, message.id);
      expect(delivered.body, message.body);
      expect(delivered.sentAt, message.sentAt);

      final touched = message.copyWith(sentAt: 9_999_999);
      expect(touched == message, isFalse);
      expect(
        message == Message.fromJson(message.toWire()).getOrThrow(),
        isTrue,
      );
    });
  });
}

// ── fixtures ────────────────────────────────────────────────────────────────

OutboundMessage _outbound({String recipient = 'b', String body = 'x'}) =>
    OutboundMessage(senderId: 'a', recipientId: recipient, body: body);

Message _message({required String id}) => Message.fromTrusted(
  id: id,
  senderId: 'app',
  recipientId: '+15550001111',
  subject: 'Alert',
  body: 'Server down',
  sentAt: 1_000_000,
  state: MessageDeliveryState.sent,
);

/// A bridge that replays one scripted reply for every invocation.
class _ScriptedBridge implements MessagingBridge {
  _ScriptedBridge(this.reply);

  final Object? reply;

  @override
  Future<Object?> invoke(String method, Object? arguments) async => reply;
}

/// A transport that scripts its failure mode or its result — for the seams
/// the InMemory adapter cannot reach.
class ScriptedTransport implements MessageTransport {
  ScriptedTransport(this.channel, {this.failure, this.result});

  @override
  final String channel;

  /// Answered by `send` when set.
  AppFailure? failure;

  /// Returned by `send` when no failure is set.
  Message? result;

  final List<OutboundMessage> sent = [];

  @override
  Future<Result<Message, AppFailure>> send(
    OutboundMessage message,
    ZfaContext context,
  ) async {
    sent.add(message);
    final scripted = failure;
    if (scripted != null) return Err(scripted);
    return Ok(result!);
  }

  @override
  Future<Result<bool, AppFailure>> acknowledge(
    String messageId,
    ZfaContext context,
  ) async => const Ok(true);
}
