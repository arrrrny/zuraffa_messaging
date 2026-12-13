// GENERATED TEST — `zfa tdd gen U7` — hand-delta seam (issue #1308).
//
// behavior_id: U7
// The vacuous-guard was replaced with real outcome assertions.

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/002-platform-transports/tdd/u7_subject.dart' as subject;

void main() {
  group('U7 (FR-007, MessagingBridge)', () {
    test('U7 — The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package\'s conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.', () async {
      expect(subject.contract.channelName, 'plugins.zuraffa.dev/messaging');
      expect(subject.contract.methods, [
        'send',
        'acknowledge',
        'blockRecipient',
        'sent',
        'reset',
      ]);
      expect(subject.contract.errorCodes, ['undeliverable']);
      expect(subject.contract.recordFields, [
        'id',
        'senderId',
        'recipientId',
        'subject',
        'body',
        'sentAt',
        'state',
      ]);
      expect(subject.contract.idGrammar, 'msg-<channel>-<n>');
      expect(subject.contract.contractVersion, isNotEmpty);

      await expectLater(
        () => subject.subject_u7('teleport', null),
        throwsA(
          isA<MessagingBridgeException>().having(
            (e) => e.code,
            'code',
            'invalid_platform_response',
          ),
        ),
      );
    });
  });
}
