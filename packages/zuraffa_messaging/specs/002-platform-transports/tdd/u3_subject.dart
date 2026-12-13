// GENERATED STUB — `zfa tdd gen U3` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U3
// source_criterion: FR-003, BridgeTransport.send
// description: A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.
//
// CONTRACT-DERIVED SUBJECT (issue #1259): the signature below is
// derived from the spec's declared Layer Contract:
//
//     send(OutboundMessage) -> Message
//
// The declared request and result types are preserved above. A
// non-renderable declared type (an entity that does not exist yet)
// renders as `Object?` so the stub compiles cleanly (FR-011); replace
// it with the declared type when implementing. This is a MINIMAL
// COMPILABLE STUB: it does NOT satisfy the behavior — the paired test
// fails on first execution (honest red). Replace this stub body with
// the real implementation of the declared contract to make the test
// pass.
// Declared parameters: outboundmessage: OutboundMessage (non-renderable declared types render as Object? until implemented)
//
// The subject name is derived from the behavior id and is deliberately
// snake_cased — the generator KNOWS the name it emits, so the lint its
// shape provably trips is suppressed here rather than renaming the
// contract surface (issue #1035).
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import 'u1_subject.dart' show ScriptedBridge;

/// Subject for behavior U3 — declared contract:
/// `send(OutboundMessage) -> Message`.
///
/// Throws [UnimplementedError] until the real implementation lands.
/// The failure the scripted bridge raises, or null to deliver.
Object? u3Failure;

/// The bridge the U3 subject drives.
final ScriptedBridge u3Bridge = ScriptedBridge((method, arguments) {
  final failure = u3Failure;
  if (failure != null) throw failure;
  return {
    'id': 'msg-sms-0',
    'senderId': 'app',
    'recipientId': 'x',
    'subject': '',
    'body': 'ok',
    'sentAt': 0,
    'state': 'sent',
  };
});

/// The transport under test (channel `sms` over [u3Bridge]).
final BridgeTransport u3Transport = BridgeTransport('sms', u3Bridge);

/// Subject for behavior U3 — declared contract:
/// `send(OutboundMessage) -> Message`.
///
/// Hand-implemented (issue #1308 hand-delta seam): sends through the
/// real [BridgeTransport] with the scripted failure armed.
Object? subject_u3(Object? outboundmessage) {
  return u3Transport.send(
    outboundmessage! as OutboundMessage,
    ZfaContext.root(),
  );
}
