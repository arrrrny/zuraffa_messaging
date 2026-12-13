// GENERATED TEST — `zfa tdd gen U5` (spec 044-test-tdd-generation).
//
// behavior_id: U5
// source_criterion: FR-005, MessagingService.send, MessageTransport.send
// kind: unit
// description: Transport failures MUST surface verbatim through `MessagingService.send` — the typed failure reaches the caller unmodified and any transport-thrown error is normalized at the boundary into a typed `AppFailure` — and failed sends MUST NOT enter the history.
//
// This test asserts the observable behavior described above.

library;

import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/001-messaging-port/tdd/u5_subject.dart'
    show failingTransport;
import '../../../specs/001-messaging-port/tdd/u5_subject.dart' as subject;

void main() {
  group('U5 (FR-005, MessagingService.send, MessageTransport.send)', () {
    test('U5 — Transport failures MUST surface verbatim through `MessagingService.send` — the typed failure reaches the caller unmodified and any transport-thrown error is normalized at the boundary into a typed `AppFailure` — and failed sends MUST NOT enter the history.', () async {
      const outbound = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        subject: 'Code',
        body: 'Code 1234',
      );

      final typed = MessagingFailures.undeliverable(
        '+15550001111',
        'recipient is blocked on this transport',
      );
      failingTransport.failureWhen = typed;
      final typedResult = await subject.subject_u5(
        'sms',
        outbound,
      ) as Result<Message, AppFailure>;
      expect(typedResult.errorOrNull, same(typed));
      expect(failingTransport.sent, isEmpty);

      final arbitrary = StateError('gateway exploded');
      failingTransport.failureWhen = AppFailure.from(arbitrary);
      final normalized = await subject.subject_u5(
        'sms',
        outbound,
      ) as Result<Message, AppFailure>;
      expect(normalized.errorOrNull, isA<UnexpectedFailure>());
      expect(normalized.errorOrNull!.message, contains('gateway exploded'));
      expect(failingTransport.sent, isEmpty);

      failingTransport.failureWhen = null;
      final delivered = await subject.subject_u5(
        'sms',
        outbound,
      ) as Result<Message, AppFailure>;
      final message = delivered.valueOrNull!;
      expect(message.id, 'msg-sms-0');
      expect(message.senderId, 'app');
      expect(message.recipientId, '+15550001111');
      expect(message.subject, 'Code');
      expect(message.body, 'Code 1234');
      expect(message.sentAt, 0);
      expect(message.state, MessageDeliveryState.sent);
      expect(failingTransport.sent.single, same(message));
    });
  });
}
