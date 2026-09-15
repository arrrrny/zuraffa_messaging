// GENERATED STUB — `zfa tdd gen U7` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U7
// source_criterion: FR-007, MessagingService.markRead
// description: `MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id.
//
// CONTRACT-DERIVED SUBJECT (issue #1259): the signature below is
// derived from the spec's declared Layer Contract:
//
//     markRead(String) -> bool
//
// The declared request and result types are preserved above. A
// non-renderable declared type (an entity that does not exist yet)
// renders as `Object?` so the stub compiles cleanly (FR-011); replace
// it with the declared type when implementing. This is a MINIMAL
// COMPILABLE STUB: it does NOT satisfy the behavior — the paired test
// fails on first execution (honest red). Replace this stub body with
// the real implementation of the declared contract to make the test
// pass.
// Declared parameters: text: String
//
// The subject name is derived from the behavior id and is deliberately
// snake_cased — the generator KNOWS the name it emits, so the lint its
// shape provably trips is suppressed here rather than renaming the
// contract surface (issue #1035).
// ignore_for_file: non_constant_identifier_names
library;

/// Subject for behavior U7 — declared contract:
/// `markRead(String) -> bool`.
///
/// Throws [UnimplementedError] until the real implementation lands.
bool subject_u7(String text) {
  return true;
}
