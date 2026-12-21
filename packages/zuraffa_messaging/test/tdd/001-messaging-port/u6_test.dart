// GENERATED TEST — `zfa tdd gen U6` (spec 044-test-tdd-generation).
//
// behavior_id: U6
// source_criterion: FR-006, MessagingService.send
// kind: unit
// description: `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.
//
// This test asserts the observable behavior described above. It is
// "honest red" on first execution: the paired subject at
// `../../../specs/001-messaging-port/tdd/u6_subject.dart` is unimplemented, so the test fails through an
// assertion (not an uncaught error, compile/load error, skip, or
// placeholder). Replace the subject's
// stub body with real implementation to make this test pass.
library;

import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/001-messaging-port/tdd/u6_subject.dart' show service;
import '../../../specs/001-messaging-port/tdd/u6_subject.dart' as subject;

void main() {
  group('U6 (FR-006, MessagingService.send)', () {
    test('U6 — `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.', () async {
      final outbound = const OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'first',
      );
      await subject.subject_u6('sms', outbound);
      await subject.subject_u6(
        'sms',
        const OutboundMessage(
          senderId: 'app',
          recipientId: '+15550001111',
          body: 'second',
        ),
      );

      final context = ZfaContext.root();
      final history = service.history(context).valueOrNull!;
      expect(history.map((m) => m.body), ['first', 'second']);
      expect(() => history.add(history.first), throwsUnsupportedError);

      final channels = service.channels(context).valueOrNull!;
      expect(channels, contains('sms'));
      expect(() => (channels as dynamic).add('email'), throwsUnsupportedError);

      final replacement = InMemoryTransport('sms');
      service.register(replacement, context);
      await subject.subject_u6(
        'sms',
        const OutboundMessage(
          senderId: 'app',
          recipientId: '+15550002222',
          body: 'third',
        ),
      );
      expect(history.map((m) => m.body), [
        'first',
        'second',
      ], reason: 'earlier snapshots never observe later sends');
      expect(service.history(context).valueOrNull!.map((m) => m.body), [
        'first',
        'second',
        'third',
      ]);
      expect(
        channels,
        contains('sms'),
        reason: 'channels snapshot stable under replacement',
      );
    });
  });
}
