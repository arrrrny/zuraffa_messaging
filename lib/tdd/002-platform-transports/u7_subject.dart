// GENERATED STUB — `zfa tdd gen U7` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U7
// source_criterion: FR-007, MessagingBridge.invoke
// description: The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.
//
// CONTRACT-DERIVED SUBJECT (issue #1259): the signature below is
// derived from the spec's declared Layer Contract:
//
//     invoke(String, Object?) -> Object?
//
// The declared request and result types are preserved above. A
// non-renderable declared type (an entity that does not exist yet)
// renders as `Object?` so the stub compiles cleanly (FR-011); replace
// it with the declared type when implementing. This is a MINIMAL
// COMPILABLE STUB: it does NOT satisfy the behavior — the paired test
// fails on first execution (honest red). Replace this stub body with
// the real implementation of the declared contract to make the test
// pass.
// Declared parameters: text: String, input: Object?
//
// The subject name is derived from the behavior id and is deliberately
// snake_cased — the generator KNOWS the name it emits, so the lint its
// shape provably trips is suppressed here rather than renaming the
// contract surface (issue #1035).
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Subject for behavior U7 — declared contract:
/// `invoke(String, Object?) -> Object?`.
///
/// Throws [UnimplementedError] until the real implementation lands.
/// The shared contract the U7 assertions read.
const MessagingChannelContract contract = MessagingChannelContract.shared;

/// Subject for behavior U7 — declared contract:
/// `invoke(String, Object?) -> Object?`.
///
/// Hand-implemented (issue #1308 hand-delta seam): exercises the
/// declared contract's method table through a scripted bridge — an
/// unknown method is the host adapter's contract error.
Object? subject_u7(String text, Object? input) {
  if (!contract.methods.contains(text)) {
    throw MessagingBridgeException(
      'invalid_platform_response',
      'method "$text" is not in the declared method table',
    );
  }
  return Future.value(null);
}
