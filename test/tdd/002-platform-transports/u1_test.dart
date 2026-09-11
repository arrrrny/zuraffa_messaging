// GENERATED TEST — `zfa tdd gen U1` (spec 044-test-tdd-generation).
//
// behavior_id: U1
// source_criterion: FR-001, MessagingBridge.invoke
// kind: unit
// description: The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`.
//
// This test asserts the observable behavior described above. It is
// "honest red" on first execution: the paired subject at
// `package:zuraffa_messaging/tdd/002-platform-transports/u1_subject.dart` is unimplemented, so the test fails through an
// assertion (not an uncaught error, compile/load error, skip, or
// placeholder). Replace the subject's
// stub body with real implementation to make this test pass.
library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/002-platform-transports/u1_subject.dart'
    show bridge;
import 'package:zuraffa_messaging/tdd/002-platform-transports/u1_subject.dart' as subject;

void main() {
  group('U1 (FR-001, MessagingBridge)', () {
    test('U1 — The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`.', () async {
      const reply = {'id': 'msg-sms-0'};
      bridge.script = (method, arguments) => reply;

      final result = await subject.subject_u1('send', {
        'channel': 'sms',
        'senderId': 'app',
        'recipientId': '+15550001111',
        'body': 'Code 1234',
      });

      expect(result, same(reply));
      expect(bridge.calls.single.method, 'send');
      expect(bridge.calls.single.arguments, isA<Map>());

      const failure = MessagingBridgeException(
        'undeliverable',
        'recipient is blocked on this transport',
      );
      expect(failure.code, 'undeliverable');
      expect(failure.message, 'recipient is blocked on this transport');
      expect(failure.toString(), contains('undeliverable'));
    });
  });
}
