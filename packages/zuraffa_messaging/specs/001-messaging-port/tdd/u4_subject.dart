// GENERATED STUB — `zfa tdd gen U4` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U4
// source_criterion: FR-004, MessagingService.send
// description: `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.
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

/// Subject for behavior U4 — declared contract:
/// `send(String, OutboundMessage) -> Message`.
///
/// Hand-implemented (issue #1308 hand-delta seam): drives one
/// `MessagingService` on which channel `sms` is registered twice —
/// [firstTransport] then [secondTransport] (last wins) — and channel
/// `push` is never registered, so the subject exercises last-wins
/// routing and the typed no-transport failure.
final InMemoryTransport firstTransport = InMemoryTransport('sms');
final InMemoryTransport secondTransport = InMemoryTransport('sms');

final MessagingService _service = MessagingService()
  ..register(firstTransport, ZfaContext.root())
  ..register(secondTransport, ZfaContext.root());

Object? subject_u4(String text, Object? outboundmessage) {
  return _service.send(
    text,
    outboundmessage! as OutboundMessage,
    ZfaContext.root(),
  );
}
