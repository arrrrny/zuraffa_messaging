// GENERATED TEST — `zfa tdd gen U4` (spec 044-test-tdd-generation).
//
// behavior_id: U4
// source_criterion: FR-004, MessagingService.send
// kind: unit
// description: `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.
//
// Hand-delta seam (issue #1308): the vacuous-guard was replaced with an
// assertion on the observable outcome named by the behavior description.
library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/001-messaging-port/u4_subject.dart'
    show firstTransport, secondTransport;
import 'package:zuraffa_messaging/tdd/001-messaging-port/u4_subject.dart'
    as subject;

void main() {
  group('U4 (FR-004, MessagingService.send)', () {
    test('U4 — `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.', () async {
      final outbound = const OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'Code 1234',
      );
      final routed = await subject.subject_u4('sms', outbound) as Message;
      expect(routed.id, 'msg-sms-0');
      expect(firstTransport.sent, isEmpty);
      expect(secondTransport.sent.single.id, 'msg-sms-0');

      await expectLater(
        subject.subject_u4('push', outbound),
        throwsA(
          isA<MessagingException>().having(
            (e) => e.code,
            'code',
            'no_transport',
          ),
        ),
      );
    });
  });
}
