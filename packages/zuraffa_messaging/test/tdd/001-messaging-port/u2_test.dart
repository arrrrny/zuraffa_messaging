// GENERATED TEST — `zfa tdd gen U2` (spec 044-test-tdd-generation).
//
// behavior_id: U2
// source_criterion: FR-002, MessageTransport.send, Message
// kind: unit
// description: `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient answers a typed `NetworkFailure` (`vendorCode: undeliverable`) and records nothing.
//
// Hand-delta seam (issue #1308): the vacuous-guard was replaced with an
// assertion on the observable outcome named by the behavior description.

import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/001-messaging-port/tdd/u2_subject.dart' as subject;

T _ok<T>(Result<T, AppFailure> result) => result.fold(
  (value) => value,
  (failure) => throw TestFailure('unexpected failure: $failure'),
);

void main() {
  group('U2 (FR-002, MessageTransport.send, Message)', () {
    test('U2 — `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient answers a typed `NetworkFailure` (`vendorCode: undeliverable`) and records nothing.', () async {
      final outbound = const OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        subject: 'Code',
        body: 'Code 1234',
      );
      final first = _ok(
        await subject.subject_u2(outbound) as Result<Message, AppFailure>,
      );
      final second = _ok(
        await subject.subject_u2(outbound) as Result<Message, AppFailure>,
      );
      expect(first.id, 'msg-sms-0');
      expect(second.id, 'msg-sms-1');
      expect(first.senderId, 'app');
      expect(first.recipientId, '+15550001111');
      expect(first.subject, 'Code');
      expect(first.body, 'Code 1234');
      expect(first.state, MessageDeliveryState.sent);
      expect(first.sentAt, isNot(0));

      final blocked = InMemoryTransport('sms')
        ..blockedRecipients.add('+15550002222');
      final result = await blocked.send(
        const OutboundMessage(
          senderId: 'app',
          recipientId: '+15550002222',
          body: 'blocked',
        ),
        ZfaContext.root(),
      );
      expect(result.isErr, isTrue);
      final failure = result.errorOrNull;
      expect(failure, isA<NetworkFailure>());
      expect((failure as NetworkFailure).vendorCode, 'undeliverable');
      expect(failure.message, contains('+15550002222'));
      expect(blocked.sent, isEmpty);
    });
  });
}
