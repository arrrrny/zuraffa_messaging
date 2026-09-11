// GENERATED TEST — `zfa tdd gen U4` — hand-delta seam (issue #1308).
//
// behavior_id: U4
// The vacuous-guard was replaced with real outcome assertions.

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/002-platform-transports/u4_subject.dart'
    show u4Bridge, u4Reply;
import 'package:zuraffa_messaging/tdd/002-platform-transports/u4_subject.dart' as subject;

void main() {
  group('U4 (FR-004, BridgeTransport.acknowledge)', () {
    test('U4 — `BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`.', () async {
      u4Reply = true;
      expect(await subject.subject_u4('msg-sms-0'), isTrue);
      expect(u4Bridge.calls.single.method, 'acknowledge');
      expect((u4Bridge.calls.single.arguments as Map)['messageId'],
          'msg-sms-0');

      u4Reply = 'yes';
      await expectLater(
        subject.subject_u4('msg-sms-1'),
        throwsA(
          isA<MessagingException>().having(
            (e) => e.code,
            'code',
            'invalid_platform_response',
          ),
        ),
      );
    });
  });
}
