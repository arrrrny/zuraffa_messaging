// GENERATED TEST — `zfa tdd gen U2` (spec 044-test-tdd-generation).
//
// behavior_id: U2
// source_criterion: FR-002, MessageTransport.send, Message
// kind: unit
// description: `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.
//
// Hand-delta seam (issue #1308): the vacuous-guard was replaced with an
// assertion on the observable outcome named by the behavior description.
library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/001-messaging-port/u2_subject.dart' as subject;

void main() {
  group('U2 (FR-002, MessageTransport.send, Message)', () {
    test('U2 — `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.', () async {
      final outbound = const OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        subject: 'Code',
        body: 'Code 1234',
      );
      final first = await subject.subject_u2(outbound) as Message;
      final second = await subject.subject_u2(outbound) as Message;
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
      await expectLater(
        blocked.send(OutboundMessage(
          senderId: 'app',
          recipientId: '+15550002222',
          body: 'blocked',
        )),
        throwsA(
          isA<MessagingException>().having(
            (e) => e.code,
            'code',
            'undeliverable',
          ),
        ),
      );
      expect(blocked.sent, isEmpty);
    });
  });
}
