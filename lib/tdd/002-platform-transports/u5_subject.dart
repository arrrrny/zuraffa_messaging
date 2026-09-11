// GENERATED SUBJECT — `zfa tdd gen U5` — hand-implemented
// (issue #1308 hand-delta seam).
library;

import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/002-platform-transports/u1_subject.dart'
    show ScriptedBridge;

/// The bridge the U5 subject drives: replays the scripting replies.
final ScriptedBridge u5Bridge = ScriptedBridge((method, arguments) {
  if (method == 'sent') {
    return [
      {
        'id': 'msg-sms-0',
        'senderId': 'app',
        'recipientId': '+15550001111',
        'subject': '',
        'body': 'first',
        'sentAt': 1,
        'state': 'sent',
      },
      {
        'id': 'msg-sms-1',
        'senderId': 'app',
        'recipientId': '+15550002222',
        'subject': '',
        'body': 'second',
        'sentAt': 2,
        'state': 'delivered',
      },
    ];
  }
  return null;
});

/// The transport under test (channel `sms` over [u5Bridge]).
final BridgeTransport u5Transport = BridgeTransport('sms', u5Bridge);

/// Subject for behavior U5 — declared contract:
/// `blockRecipient(String) -> void`.
Future<void> subject_u5(String text) {
  return u5Transport.blockRecipient(text);
}

/// Observes the native send log through the real surface.
Future<List<Message>> subject_u5_sent_logs() => u5Transport.sentLogs();

/// Clears the native store through the real surface.
Future<void> subject_u5_reset() => u5Transport.reset();
