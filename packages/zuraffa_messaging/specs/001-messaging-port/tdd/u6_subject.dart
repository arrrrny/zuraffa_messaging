// GENERATED STUB — `zfa tdd gen U6` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U6
// source_criterion: FR-006, MessagingService.send
// description: `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.
//
// CONTRACT-DERIVED SUBJECT (issue #1259): the signature below is
// derived from the spec's declared Layer Contract:
//
//     send(String, OutboundMessage) -> Message
//
// The declared request and result types are preserved above. A
// non-renderable declared type (an entity that does not exist yet)
// renders as `Object?` so the stub compiles cleanly (FR-011); replace
// it with the declared type when implementing. This is a MINIMAL
// COMPILABLE STUB: it does NOT satisfy the behavior — the paired test
// fails on first execution (honest red). Replace this stub body with
// the real implementation of the declared contract to make the test
// pass.
// Declared parameters: text: String, outboundmessage: OutboundMessage (non-renderable declared types render as Object? until implemented)
//
// The subject name is derived from the behavior id and is deliberately
// snake_cased — the generator KNOWS the name it emits, so the lint its
// shape provably trips is suppressed here rather than renaming the
// contract surface (issue #1035).
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Subject for behavior U6 — declared contract:
/// `send(String, OutboundMessage) -> Message`.
///
/// Hand-implemented (issue #1308 hand-delta seam): drives a
/// `MessagingService` whose channel `sms` transport always delivers,
/// so the subject builds the send history the snapshot contract is
/// asserted against.
final InMemoryTransport _transport = InMemoryTransport('sms');
final MessagingService _service = MessagingService()
  ..register(_transport, ZfaContext.root());

/// The service whose history/channels snapshots the test asserts on.
MessagingService get service => _service;
InMemoryTransport get transport => _transport;

Object? subject_u6(String text, Object? outboundmessage) {
  return _service.send(
    text,
    outboundmessage! as OutboundMessage,
    ZfaContext.root(),
  );
}
