import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Spec `001-messaging-port` — transports, channel routing, history,
/// receipts, and the typed failure taxonomy (pure Dart throughout).
void main() {
  final context = ZfaContext.root();

  group('InMemoryTransport', () {
    test('sends messages with generated ids and sent state', () async {
      final transport = InMemoryTransport('sms');

      final message = (await transport.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: '+15550001111',
          body: 'Code 1234',
        ),
        context,
      )).valueOrNull!;

      expect(message.id, startsWith('msg-sms-'));
      expect(message.state, MessageDeliveryState.sent);
      expect(message.body, 'Code 1234');
      expect(transport.sent, hasLength(1));

      final second = (await transport.send(
        const OutboundMessage(senderId: 'app', recipientId: 'x', body: 'b'),
        context,
      )).valueOrNull!;
      expect(second.id, isNot(message.id), reason: 'ids are unique per send');
    });

    test('blocked recipients are typed undeliverable failures', () async {
      final transport = InMemoryTransport('push')
        ..blockedRecipients.add('dead-device');

      final result = await transport.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'dead-device',
          body: 'x',
        ),
        context,
      );

      expect(result.isErr, isTrue);
      final failure = result.errorOrNull!;
      expect(failure, isA<NetworkFailure>());
      expect((failure as NetworkFailure).vendorCode, 'undeliverable');
      expect(transport.sent, isEmpty, reason: 'failed sends record nothing');
    });

    test('acknowledge records the receipt', () async {
      final transport = InMemoryTransport('email');
      final message = (await transport.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'ada@example.test',
          subject: 'Hi',
          body: 'Welcome!',
        ),
        context,
      )).valueOrNull!;

      final applied = await transport.acknowledge(message.id, context);
      expect(applied.valueOrNull, isTrue);
      expect(transport.acknowledged, [message.id]);
    });
  });

  group('MessagingService — channel routing', () {
    test('routes sends to the registered transport per channel', () async {
      final sms = InMemoryTransport('sms');
      final push = InMemoryTransport('push');
      final messaging = MessagingService([sms, push]);

      final smsMessage = (await messaging.send(
        'sms',
        const OutboundMessage(senderId: 'app', recipientId: '+1', body: 'x'),
        context,
      )).valueOrNull!;
      final pushMessage = (await messaging.send(
        'push',
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'device-9',
          body: 'y',
        ),
        context,
      )).valueOrNull!;

      expect(smsMessage.id, startsWith('msg-sms-'));
      expect(pushMessage.id, startsWith('msg-push-'));
      expect(sms.sent, hasLength(1));
      expect(push.sent, hasLength(1));
      expect(
        messaging.channels(context).valueOrNull,
        containsAll(['sms', 'push']),
      );
    });

    test('sending on an unregistered channel is a typed failure', () async {
      final messaging = MessagingService();

      final result = await messaging.send(
        'fax',
        const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'x'),
        context,
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.code, 'no_transport');
    });

    test(
      'a later registration for the same channel replaces the first',
      () async {
        final first = InMemoryTransport('sms');
        final second = InMemoryTransport('sms');
        final messaging = MessagingService([first, second]);

        await messaging.send(
          'sms',
          const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'x'),
          context,
        );

        expect(first.sent, isEmpty);
        expect(second.sent, hasLength(1));
      },
    );
  });

  group('history + receipts', () {
    test('history lists every sent message in order', () async {
      final messaging = MessagingService([InMemoryTransport('sms')]);

      await messaging.send(
        'sms',
        const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'first'),
        context,
      );
      await messaging.send(
        'sms',
        const OutboundMessage(senderId: 'a', recipientId: 'c', body: 'second'),
        context,
      );

      expect(messaging.history(context).valueOrNull!.map((m) => m.body), [
        'first',
        'second',
      ]);
    });

    test(
      'markRead routes to the sending transport; unknown ids are false',
      () async {
        final transport = InMemoryTransport('push');
        final messaging = MessagingService([transport]);
        final message = (await messaging.send(
          'push',
          const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'x'),
          context,
        )).valueOrNull!;

        expect(
          (await messaging.markRead(message.id, context)).valueOrNull,
          isTrue,
        );
        expect(transport.acknowledged, [message.id]);
        expect(
          (await messaging.markRead('msg-unknown', context)).valueOrNull,
          isFalse,
        );
      },
    );
  });

  group('MessagingModule', () {
    test('exposes the service as a kernel module', () async {
      final module = MessagingModule(
        service: MessagingService([InMemoryTransport('sms')]),
      );

      final started = await module.start(context);
      expect(started.isOk, isTrue);

      final message = (await module.service.send(
        'sms',
        const OutboundMessage(senderId: 'a', recipientId: 'b', body: 'di'),
        context,
      )).valueOrNull!;
      expect(message.body, 'di');

      await module.stop();
      await module.stop();
      expect(module.service.channels(context).valueOrNull, isEmpty);
    });
  });
}
