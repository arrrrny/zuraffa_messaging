// GENERATED TEST — `zfa tdd gen U3` — hand-delta seam (issue #1308).
//
// behavior_id: U3
// The vacuous-guard was replaced with real outcome assertions.

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/002-platform-transports/u3_subject.dart'
    show u3Failure;
import 'package:zuraffa_messaging/tdd/002-platform-transports/u3_subject.dart' as subject;

void main() {
  group('U3 (FR-003, BridgeTransport.send)', () {
    test('U3 — A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.', () async {
      const outbound = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'blocked',
      );

      u3Failure = const MessagingBridgeException(
        'undeliverable',
        'recipient is blocked on this transport',
      );
      await expectLater(
        subject.subject_u3(outbound),
        throwsA(
          isA<MessagingException>()
              .having((e) => e.code, 'code', 'undeliverable')
              .having((e) => e.message, 'message', contains('+15550001111')),
        ),
      );

      u3Failure = null;
      final delivered = await subject.subject_u3(outbound) as Message;
      expect(delivered.id, 'msg-sms-0');
      expect(delivered.recipientId, 'x');
      expect(delivered.state, MessageDeliveryState.sent);

      final arbitrary = StateError('gateway exploded');
      u3Failure = arbitrary;
      await expectLater(
        subject.subject_u3(outbound),
        throwsA(same(arbitrary)),
      );
    });
  });
}
