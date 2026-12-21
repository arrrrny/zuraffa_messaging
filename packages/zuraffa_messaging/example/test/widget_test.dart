// Executable documentation: send, history, markRead, and the
// no_transport failure path.
library;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging_example/main.dart';

void main() {
  testWidgets('send -> history -> markRead -> no_transport failure', (
    tester,
  ) async {
    final sms = InMemoryTransport('sms');
    final messaging = MessagingService([sms, InMemoryTransport('push')]);
    await tester.pumpWidget(
      ZuraffaMessagingExampleApp(initialService: messaging),
    );

    // Send on the sms channel: the history tile renders the message.
    await tester.tap(find.byKey(const Key('send')));
    await tester.pumpAndSettle();
    final message = messaging.history(ZfaContext.root()).valueOrNull!.single;
    expect(message.recipientId, '+905550001234');
    expect(message.body, 'Your code is 1234');

    // markRead acknowledges via the transport; the history entry keeps
    // its immutable sent state by design.
    await tester.dragUntilVisible(
      find.byKey(Key('mark-read-${message.id}')),
      find.byType(ListView),
      const Offset(0, -120),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('mark-read-${message.id}')));
    await tester.pumpAndSettle();
    expect(sms.acknowledged, contains(message.id));
    expect(find.byKey(const Key('error-banner')), findsNothing);

    // Selecting 'email (no transport)' and sending surfaces the typed
    // no_transport failure in the banner.
    await tester.tap(find.byKey(const Key('channel-picker')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('email (no transport)').last);
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.byKey(const Key('send')),
      find.byType(ListView),
      const Offset(0, 120),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('send')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('error-banner')), findsOneWidget);
  });

  test(
    'send on a channel with no transport answers the typed failure',
    () async {
      final messaging = MessagingService([InMemoryTransport('sms')]);
      final result = await messaging.send(
        'email',
        const OutboundMessage(
          senderId: 'app',
          recipientId: 'x@y.z',
          body: 'hi',
        ),
        ZfaContext.root(),
      );
      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.code, 'no_transport');
    },
  );
}
