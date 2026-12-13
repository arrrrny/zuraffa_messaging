// GENERATED STUB — `zfa tdd gen U6` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U6
// source_criterion: FR-006, BridgeTransport.send, Message
// description: A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field.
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

/// Subject for behavior U6 — declared contract:
/// `send(OutboundMessage) -> Message`.
///
/// Throws [UnimplementedError] until the real implementation lands.
/// The scripted send reply for the U6 decode contract.
Object? u6Reply;

/// The bridge the U6 subject drives.
final ScriptedBridge u6Bridge = ScriptedBridge((method, arguments) {
  if (method == 'send') return u6Reply;
  return null;
});

/// The transport under test (channel `sms` over [u6Bridge]).
final BridgeTransport u6Transport = BridgeTransport('sms', u6Bridge);

/// Subject for behavior U6 — declared contract:
/// `send(OutboundMessage) -> Message`.
///
/// Hand-implemented (issue #1308 hand-delta seam): sends through the
/// real [BridgeTransport] with the scripted (possibly malformed)
/// reply.
Object? subject_u6(Object? outboundmessage) {
  return u6Transport.send(
    outboundmessage! as OutboundMessage,
    ZfaContext.root(),
  );
}
