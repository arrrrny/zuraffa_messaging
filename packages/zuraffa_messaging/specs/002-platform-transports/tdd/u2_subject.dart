// GENERATED STUB — `zfa tdd gen U2` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U2
// source_criterion: FR-002, BridgeTransport.send, Message
// description: `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.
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

/// Subject for behavior U2 — declared contract:
/// `send(OutboundMessage) -> Message`.
///
/// Throws [UnimplementedError] until the real implementation lands.
/// The scripted native store reply for the U2 send contract.
Object? u2Reply;

/// The bridge the U2 subject drives.
final ScriptedBridge u2Bridge = ScriptedBridge((method, arguments) {
  if (method == 'send') return u2Reply;
  return null;
});

/// The transport under test (channel `sms` over [u2Bridge]).
final BridgeTransport u2Transport = BridgeTransport('sms', u2Bridge);

/// Subject for behavior U2 — declared contract:
/// `send(OutboundMessage) -> Message`.
///
/// Hand-implemented (issue #1308 hand-delta seam): sends through the
/// real [BridgeTransport] over the scripted bridge.
Object? subject_u2(Object? outboundmessage) {
  return u2Transport.send(
    outboundmessage! as OutboundMessage,
    ZfaContext.root(),
  );
}
