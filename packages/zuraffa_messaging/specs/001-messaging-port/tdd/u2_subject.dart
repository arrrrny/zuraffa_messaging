// GENERATED STUB — `zfa tdd gen U2` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U2
// source_criterion: FR-002, MessageTransport.send, Message
// description: `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.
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

/// Subject for behavior U2 — declared contract:
/// `send(OutboundMessage) -> Message`.
///
/// Hand-implemented (issue #1308 hand-delta seam): drives one
/// pure-Dart `InMemoryTransport` for channel `sms` and returns the
/// persisted [Message] — the behavior under test is the transport's
/// persistence contract itself, including its per-instance id
/// sequence.
final InMemoryTransport _transport = InMemoryTransport('sms');

Object? subject_u2(Object? outboundmessage) {
  return _transport.send(
    outboundmessage! as OutboundMessage,
    ZfaContext.root(),
  );
}
