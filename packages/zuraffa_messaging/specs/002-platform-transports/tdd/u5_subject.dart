// GENERATED STUB — `zfa tdd gen U5` (spec 044-test-tdd-generation).
//
// behavior_id: U5
// source_criterion: FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset
// description: the bridge scripting surface returns typed Results.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import 'u1_subject.dart' show ScriptedBridge;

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

final BridgeTransport u5Transport = BridgeTransport('sms', u5Bridge);

Future<Result<void, AppFailure>> subject_u5(String text) {
  return u5Transport.blockRecipient(text);
}

Future<Result<List<Message>, AppFailure>> subject_u5_sent_logs() =>
    u5Transport.sentLogs();

Future<Result<void, AppFailure>> subject_u5_reset() => u5Transport.reset();
