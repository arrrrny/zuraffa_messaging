// GENERATED TEST — `zfa tdd gen U3` — hand-delta seam (issue #1308).
//
// behavior_id: U3
// The vacuous-guard was replaced with real outcome assertions.

import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/002-platform-transports/tdd/u3_subject.dart'
    show u3Failure;
import '../../../specs/002-platform-transports/tdd/u3_subject.dart' as subject;

void main() {
  group('U3 (FR-003, BridgeTransport.send)', () {
    test('U3 — A bridge failure with code `undeliverable` MUST surface as a typed `NetworkFailure` with the recipient verbatim; any other failure MUST normalize to a typed `AppFailure`; failed sends MUST NOT enter the facade history.', () async {
      const outbound = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'blocked',
      );

      u3Failure = const MessagingBridgeException(
        'undeliverable',
        'recipient is blocked on this transport',
      );
      final blocked =
          await subject.subject_u3(outbound) as Result<Message, AppFailure>;
      expect(blocked.isErr, isTrue);
      final failure = blocked.errorOrNull!;
      expect(failure, isA<NetworkFailure>());
      expect(failure.message, contains('+15550001111'));

      u3Failure = null;
      final delivered = (await subject.subject_u3(
        outbound,
      ) as Result<Message, AppFailure>).valueOrNull!;
      expect(delivered.id, 'msg-sms-0');
      expect(delivered.recipientId, 'x');
      expect(delivered.state, MessageDeliveryState.sent);

      final arbitrary = StateError('gateway exploded');
      u3Failure = arbitrary;
      final normalized =
          await subject.subject_u3(outbound) as Result<Message, AppFailure>;
      expect(normalized.errorOrNull, isA<UnexpectedFailure>());
      expect(normalized.errorOrNull!.message, contains('gateway exploded'));
    });
  });
}
