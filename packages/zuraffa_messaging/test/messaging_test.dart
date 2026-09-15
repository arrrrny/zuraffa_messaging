import 'package:get_it/get_it.dart';
import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Spec `001-messaging-port` — transports, channel routing, history,
/// receipts, and the typed error taxonomy (pure Dart throughout).
void main() {
  group('InMemoryTransport', () {
    test('sends messages with generated ids and sent state', () async {
      final transport = InMemoryTransport('sms');

      final message = await transport.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: '+15550001111',
          body: 'Code 1234',
        ),
      );

      expect(message.id, startsWith('msg-sms-'));
      expect(message.state, MessageDeliveryState.sent);
      expect(message.body, 'Code 1234');
      expect(transport.sent, hasLength(1));

      final second = await transport.send(
        const OutboundMessage(senderId: 'app', recipientId: 'x', body: 'b'),
      );
      expect(second.id, isNot(message.id), reason: 'ids are unique per send');
    });

    test('blocked recipients are typed undeliverable errors', () async {
      final transport = InMemoryTransport('push')
        ..blockedRecipients.add('dead-device');

      await expectLater(
        transport.send(
          const OutboundMessage(
            senderId: 'app',
            recipientId: 'dead-device',
            body: 'x',
          ),
        ),
        throwsA(
          isA<MessagingException>().having(
            (e) => e.code,
            'code',
            'undeliverable',
          ),
        ),
      );
      expect(transport.sent, isEmpty, reason: 'failed sends record nothing');
    });

    test('acknowledge records the receipt', () async {
      final transport = InMemoryTransport('email');
      final message = await transport.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'ada@example.test',
          subject: 'Hi',
          body: 'Welcome!',
        ),
      );

      expect(await transport.acknowledge(message.id), isTrue);
      expect(transport.acknowledged, [message.id]);
    });
  });

  group('MessagingService — channel routing', () {
    test('routes sends to the registered transport per channel', () async {
      final sms = InMemoryTransport('sms');
      final push = InMemoryTransport('push');
      final messaging = MessagingService()
        ..register(sms)
        ..register(push);

      final smsMessage = await messaging.send(
        'sms',
        const OutboundMessage(senderId: 'app', recipientId: '+1', body: 'x'),
      );
      final pushMessage = await messaging.send(
        'push',
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'device-9',
          body: 'y',
        ),
      );

      expect(smsMessage.id, startsWith('msg-sms-'));
      expect(pushMessage.id, startsWith('msg-push-'));
      expect(sms.sent, hasLength(1));
      expect(push.sent, hasLength(1));
      expect(messaging.channels, containsAll(['sms', 'push']));
    });

    test('sending on an unregistered channel is a typed error', () async {
      final messaging = MessagingService();

      await expectLater(
        messaging.send(
          'fax',
          const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'x'),
        ),
        throwsA(
          isA<MessagingException>().having(
            (e) => e.code,
            'code',
            'no_transport',
          ),
        ),
      );
    });

    test(
      'a later registration for the same channel replaces the first',
      () async {
        final first = InMemoryTransport('sms');
        final second = InMemoryTransport('sms');
        final messaging = MessagingService()
          ..register(first)
          ..register(second);

        await messaging.send(
          'sms',
          const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'x'),
        );

        expect(first.sent, isEmpty);
        expect(second.sent, hasLength(1));
      },
    );
  });

  group('history + receipts', () {
    test('history lists every sent message in order', () async {
      final messaging = MessagingService()..register(InMemoryTransport('sms'));

      await messaging.send(
        'sms',
        const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'first'),
      );
      await messaging.send(
        'sms',
        const OutboundMessage(senderId: 'a', recipientId: 'c', body: 'second'),
      );

      expect(messaging.history.map((m) => m.body), ['first', 'second']);
    });

    test(
      'markRead routes to the sending transport; unknown ids are false',
      () async {
        final transport = InMemoryTransport('push');
        final messaging = MessagingService()..register(transport);
        final message = await messaging.send(
          'push',
          const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'x'),
        );

        expect(await messaging.markRead(message.id), isTrue);
        expect(transport.acknowledged, [message.id]);
        expect(await messaging.markRead('msg-unknown'), isFalse);
      },
    );
  });

  group('registerMessagingDependencies', () {
    test('wires the service onto GetIt', () async {
      final getIt = GetIt.asNewInstance();
      registerMessagingDependencies(getIt);

      final messaging = getIt<MessagingService>();
      messaging.register(InMemoryTransport('sms'));

      final message = await messaging.send(
        'sms',
        const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'di'),
      );
      expect(message.body, 'di');
    });
  });
}
