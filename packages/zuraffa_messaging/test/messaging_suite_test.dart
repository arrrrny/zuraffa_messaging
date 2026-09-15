import 'package:get_it/get_it.dart';
import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Spec `001-messaging-port` — additive gap coverage over the untested
/// surface: outbound defaults, id sequencing, field mapping, verbatim error
/// surfacing, unmodifiable history/channels, prefix-based receipt routing,
/// singleton identity, delivery-state vocabulary, and entity contracts.
/// The shipped suite (`test/messaging_test.dart`) is untouched.
void main() {
  group('OutboundMessage defaults (FR-001)', () {
    test(
        'U1: OutboundMessage is const-constructible with subject/metadata '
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
    test(
        'U2: ids follow the deterministic per-instance sequence '
        'msg-<channel>-0, -1, … in send order', () async {
      final transport = InMemoryTransport('sms');

      final first = await transport.send(_outbound());
      final second = await transport.send(_outbound());

      expect(first.id, 'msg-sms-0');
      expect(second.id, 'msg-sms-1');
    });

    test(
        'U3: the sent Message carries sender/recipient/subject verbatim '
        '(full field mapping)', () async {
      final transport = InMemoryTransport('push');

      final message = await transport.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'device-9',
          subject: 'Alert',
          body: 'Server down',
        ),
      );

      expect(message.senderId, 'app');
      expect(message.recipientId, 'device-9');
      expect(message.subject, 'Alert');
      expect(message.body, 'Server down');
      expect(message.state, MessageDeliveryState.sent);
      expect(message.sentAt, isPositive);
    });

    test(
        'U4: acknowledge records every id and reports true '
        '(best-effort recorder)', () async {
      final transport = InMemoryTransport('email');

      expect(await transport.acknowledge('whatever-1'), isTrue);
      expect(await transport.acknowledge('whatever-2'), isTrue);
      expect(transport.acknowledged, ['whatever-1', 'whatever-2']);
    });
  });

  group('send surface — errors + identity (FR-004, FR-005)', () {
    test(
        'U5: a transport\'s undeliverable failure surfaces verbatim and the '
        'failed send never enters history', () async {
      final transport = InMemoryTransport('sms')
        ..blockedRecipients.add('dead-number');
      final messaging = MessagingService()..register(transport);

      await expectLater(
        messaging.send('sms', _outbound(recipient: 'dead-number')),
        throwsA(
          isA<MessagingException>().having(
            (e) => e.code,
            'code',
            'undeliverable',
          ),
        ),
      );
      expect(messaging.history, isEmpty);
      expect(transport.sent, isEmpty);
    });

    test(
        'U6: a transport\'s arbitrary (non-typed) exception propagates '
        'verbatim — never wrapped or converted', () async {
      final boom = StateError('smtp gateway down');
      final messaging = MessagingService()
        ..register(ScriptedTransport('email', error: boom));

      await expectLater(
        messaging.send('email', _outbound()),
        throwsA(same(boom)),
      );
    });

    test(
        'U7: send returns the same Message instance that entered the '
        'transport\'s record and the history', () async {
      final transport = InMemoryTransport('sms');
      final messaging = MessagingService()..register(transport);

      final returned = await messaging.send('sms', _outbound());

      expect(identical(returned, transport.sent.single), isTrue);
      expect(identical(returned, messaging.history.single), isTrue);
    });
  });

  group('history + channels snapshots (FR-006)', () {
    test(
        'U8: history is an unmodifiable snapshot — external mutation throws '
        'and never leaks', () async {
      final messaging = MessagingService()
        ..register(InMemoryTransport('sms'));
      await messaging.send('sms', _outbound());

      final snapshot = messaging.history;
      await messaging.send('sms', _outbound(recipient: 'c', body: 'second'));

      expect(snapshot, hasLength(1));
      expect(messaging.history, hasLength(2));
      expect(() => snapshot.add(snapshot.first), throwsUnsupportedError);
    });

    test(
        'U9: channels is an unmodifiable snapshot of current registrations, '
        'stable under replacement', () async {
      final sms = InMemoryTransport('sms');
      final messaging = MessagingService()..register(sms);

      final snapshot = messaging.channels;
      messaging.register(InMemoryTransport('push'));
      messaging.register(InMemoryTransport('sms'));

      expect(snapshot.contains('push'), isFalse,
          reason: 'earlier snapshots do not observe later registrations');
      expect(messaging.channels, containsAll(['sms', 'push']));
      expect(messaging.channels, hasLength(2),
          reason: 'replacement keeps the channel set stable');
    });
  });

  group('receipt routing (FR-007)', () {
    test(
        'U10: a history id whose prefix matches no registered channel reads '
        'as unknown (markRead → false)', () async {
      final messaging = MessagingService()
        ..register(ScriptedTransport(
          'email',
          result: _message(id: 'weird-1', channel: 'email'),
        ));
      await messaging.send('email', _outbound());

      expect(await messaging.markRead('weird-1'), isFalse);
      expect(await messaging.markRead('msg-never-sent'), isFalse);
    });

    test(
        'U11: markRead routes by the msg-<channel>- prefix to the CURRENT '
        'transport — a replacement acknowledges its predecessor\'s ids',
        () async {
      final push = InMemoryTransport('push');
      final replaced = InMemoryTransport('sms');
      final replacement = InMemoryTransport('sms');
      final messaging = MessagingService()
        ..register(push)
        ..register(replaced);

      final message = await messaging.send('sms', _outbound());
      messaging.register(replacement);

      expect(await messaging.markRead(message.id), isTrue);
      expect(replacement.acknowledged, [message.id]);
      expect(replaced.acknowledged, isEmpty);
      expect(push.acknowledged, isEmpty);
    });
  });

  group('composition root (FR-008)', () {
    test(
        'U12: registerMessagingDependencies registers a lazy singleton — '
        'repeated resolution yields the same instance', () {
      final getIt = GetIt.asNewInstance();
      registerMessagingDependencies(getIt);

      final first = getIt<MessagingService>();
      final second = getIt<MessagingService>();

      expect(identical(first, second), isTrue);
    });
  });

  group('entity contracts (FR-009)', () {
    test(
        'U13: MessageDeliveryState exposes exactly the seven lifecycle '
        'states', () {
      expect(
        MessageDeliveryState.values.map((s) => s.name),
        ['queued', 'sending', 'sent', 'delivered', 'read', 'failed',
         'cancelled'],
      );
    });

    test(
        'U14: Message round-trips toJson → fromJson preserving every field; '
        'copyWith replaces only given fields; equality is field-based', () {
      final message = _message(id: 'msg-sms-0', channel: 'sms');

      final back = Message.fromJson(message.toJson());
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
      expect(message == Message.fromJson(message.toJson()), isTrue);
    });
  });
}

// ── fixtures ────────────────────────────────────────────────────────────────

OutboundMessage _outbound({String recipient = 'b', String body = 'x'}) =>
    OutboundMessage(senderId: 'a', recipientId: recipient, body: body);

Message _message({required String id, required String channel}) => Message(
      id: id,
      senderId: 'app',
      recipientId: '+15550001111',
      subject: 'Alert',
      body: 'Server down',
      sentAt: 1_000_000,
      state: MessageDeliveryState.sent,
    );

/// A transport that scripts its failure mode (typed or arbitrary) or its
/// result — for the seams the InMemory adapter cannot reach.
class ScriptedTransport implements MessageTransport {
  ScriptedTransport(this.channel, {this.error, this.result});

  @override
  final String channel;

  /// Thrown verbatim by `send` when set.
  Object? error;

  /// Returned by `send` when no error is set.
  Message? result;

  final List<OutboundMessage> sent = [];

  @override
  Future<Message> send(OutboundMessage message) async {
    sent.add(message);
    final failure = error;
    if (failure != null) throw failure;
    return result!;
  }

  @override
  Future<bool> acknowledge(String messageId) async => true;
}
