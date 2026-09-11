// GENERATED TEST — `zfa tdd gen U6` — hand-delta seam (issue #1308).
//
// behavior_id: U6
// The vacuous-guard was replaced with real outcome assertions.

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/002-platform-transports/u6_subject.dart'
    show u6Reply;
import 'package:zuraffa_messaging/tdd/002-platform-transports/u6_subject.dart' as subject;

void main() {
  group('U6 (FR-006, BridgeTransport.send, Message)', () {
    test('U6 — A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field.', () async {
      const outbound = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'x',
      );

      u6Reply = {
        'senderId': 'app',
        'recipientId': '+15550001111',
        'subject': '',
        'body': 'x',
        'sentAt': 0,
        'state': 'sent',
      };
      await expectLater(
        subject.subject_u6(outbound),
        throwsA(
          isA<MessagingException>()
              .having((e) => e.code, 'code', 'invalid_platform_response')
              .having((e) => e.message, 'message', contains('id')),
        ),
      );

      u6Reply = {
        'id': 'msg-sms-0',
        'senderId': 'app',
        'recipientId': '+15550001111',
        'subject': '',
        'body': 'x',
        'sentAt': 0,
        'state': 'teleported',
      };
      await expectLater(
        subject.subject_u6(outbound),
        throwsA(
          isA<MessagingException>()
              .having((e) => e.code, 'code', 'invalid_platform_response')
              .having((e) => e.message, 'message', contains('teleported')),
        ),
      );

      u6Reply = {
        'id': 'msg-sms-0',
        'senderId': 'app',
        'recipientId': '+15550001111',
        'subject': '',
        'body': 'x',
        'sentAt': 'soon',
        'state': 'sent',
      };
      await expectLater(
        subject.subject_u6(outbound),
        throwsA(
          isA<MessagingException>()
              .having((e) => e.code, 'code', 'invalid_platform_response')
              .having((e) => e.message, 'message', contains('sentAt')),
        ),
      );
    });
  });
}
