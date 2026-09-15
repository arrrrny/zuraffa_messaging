// GENERATED STUB — `zfa tdd gen U8` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U8
// source_criterion: FR-008, MessagingService.register
// description: The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.
//
// CONTRACT-DERIVED SUBJECT (issue #1259): the signature below is
// derived from the spec's declared Layer Contract:
//
//     register(MessageTransport) -> void
//
// The declared request and result types are preserved above. A
// non-renderable declared type (an entity that does not exist yet)
// renders as `Object?` so the stub compiles cleanly (FR-011); replace
// it with the declared type when implementing. This is a MINIMAL
// COMPILABLE STUB: it does NOT satisfy the behavior — the paired test
// fails on first execution (honest red). Replace this stub body with
// the real implementation of the declared contract to make the test
// pass.
// Declared parameters: messagetransport: MessageTransport (non-renderable declared types render as Object? until implemented)
//
// The subject name is derived from the behavior id and is deliberately
// snake_cased — the generator KNOWS the name it emits, so the lint its
// shape provably trips is suppressed here rather than renaming the
// contract surface (issue #1035).
// ignore_for_file: non_constant_identifier_names
library;

import 'package:get_it/get_it.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// The container the composition root wired (exposed for the test to
/// resolve and assert singleton identity).
final GetIt getIt = GetIt.asNewInstance();

/// Subject for behavior U8 — declared contract:
/// `register(MessageTransport) -> void`.
///
/// Hand-implemented (issue #1308 hand-delta seam): runs the
/// composition root against a fresh GetIt instance — the test asserts
/// lazy-singleton identity on the exposed container.
void subject_u8(Object? messagetransport) {
  registerMessagingDependencies(getIt);
}
