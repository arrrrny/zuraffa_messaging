// GENERATED TEST — `zfa tdd gen U5` — hand-delta seam (issue #1308).
//
// behavior_id: U5
// The vacuous-guard was replaced with real outcome assertions.

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/002-platform-transports/tdd/u5_subject.dart' as subject;

void main() {
  group('U5 (FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset)', () {
    test('U5 — `BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter\'s harness contract.', () async {
      final blocked = await subject.subject_u5('+15550003333');
      expect(blocked.isOk, isTrue);
      expect(subject.u5Bridge.calls.last.method, 'blockRecipient');
      expect(
        (subject.u5Bridge.calls.last.arguments as Map)['recipient'],
        '+15550003333',
      );

      final logs = (await subject.subject_u5_sent_logs()).valueOrNull!;
      expect(subject.u5Bridge.calls.last.method, 'sent');
      expect(logs.map((m) => m.body), ['first', 'second']);
      expect(logs[0].id, 'msg-sms-0');
      expect(logs[0].senderId, 'app');
      expect(logs[0].recipientId, '+15550001111');
      expect(logs[1].id, 'msg-sms-1');
      expect(logs[1].senderId, 'app');
      expect(logs[1].recipientId, '+15550002222');
      expect(logs[1].state, MessageDeliveryState.delivered);

      final reset = await subject.subject_u5_reset();
      expect(reset.isOk, isTrue);
      expect(subject.u5Bridge.calls.last.method, 'reset');
    });
  });
}
