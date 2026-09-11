// GENERATED SUBJECT — `zfa tdd gen U4` — hand-implemented
// (issue #1308 hand-delta seam).
library;

import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/002-platform-transports/u1_subject.dart'
    show ScriptedBridge;

/// The scripted acknowledge reply.
Object? u4Reply = true;

/// The bridge the U4 subject drives.
final ScriptedBridge u4Bridge = ScriptedBridge((method, arguments) {
  if (method == 'acknowledge') return u4Reply;
  return null;
});

/// The transport under test (channel `sms` over [u4Bridge]).
final BridgeTransport u4Transport = BridgeTransport('sms', u4Bridge);

/// Subject for behavior U4 — declared contract:
/// `acknowledge(String) -> bool`.
Future<bool> subject_u4(String text) {
  return u4Transport.acknowledge(text);
}
