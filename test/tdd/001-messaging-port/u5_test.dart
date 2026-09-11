// GENERATED TEST — `zfa tdd gen U5` (spec 044-test-tdd-generation).
//
// behavior_id: U5
// source_criterion: FR-005, MessagingService.send, MessageTransport.send
// kind: unit
// description: Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.
//
// This test asserts the observable behavior described above. It is
// "honest red" on first execution: the paired subject at
// `package:zuraffa_messaging/tdd/001-messaging-port/u5_subject.dart` is unimplemented, so the test fails through an
// assertion (not an uncaught error, compile/load error, skip, or
// placeholder). Replace the subject's
// stub body with real implementation to make this test pass.
library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/001-messaging-port/u5_subject.dart'
    show failingTransport;
import 'package:zuraffa_messaging/tdd/001-messaging-port/u5_subject.dart'
    as subject;

void main() {
  group('U5 (FR-005, MessagingService.send, MessageTransport.send)', () {
    test('U5 — Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.', () async {
      const outbound = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        subject: 'Code',
        body: 'Code 1234',
      );

      final typed = MessagingException.undeliverable(
        '+15550001111',
        'recipient is blocked on this transport',
      );
      failingTransport.throwsWhen = typed;
      await expectLater(
        subject.subject_u5('sms', outbound),
        throwsA(same(typed)),
      );
      expect(failingTransport.sent, isEmpty);

      final arbitrary = StateError('gateway exploded');
      failingTransport.throwsWhen = arbitrary;
      await expectLater(
        subject.subject_u5('sms', outbound),
        throwsA(same(arbitrary)),
      );
      expect(failingTransport.sent, isEmpty);

      failingTransport.throwsWhen = null;
      final delivered = await subject.subject_u5('sms', outbound) as Message;
      expect(delivered.id, 'msg-sms-0');
      expect(delivered.senderId, 'app');
      expect(delivered.recipientId, '+15550001111');
      expect(delivered.subject, 'Code');
      expect(delivered.body, 'Code 1234');
      expect(delivered.sentAt, 0);
      expect(delivered.state, MessageDeliveryState.sent);
      expect(failingTransport.sent.single, same(delivered));
    });
  });
}
