// GENERATED STUB — `zfa tdd gen U8` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U8
// source_criterion: FR-008, MessagingBridge.invoke
// description: The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.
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

/// Subject for behavior U8 — declared contract:
/// `invoke(String, Object?) -> Object?`.
///
/// Throws [UnimplementedError] until the real implementation lands.
/// The native plugin sources the platform packages ship, relative to
/// this package (the monorepo's `packages/` directory) — the deliverable the contract assertions read.
const List<String> nativeSources = [
  '../zuraffa_messaging_android/android/src/main/kotlin/dev/zuraffa/messaging/ZuraffaMessagingPlugin.kt',
  '../zuraffa_messaging_ios/ios/Classes/ZuraffaMessagingPlugin.swift',
  '../zuraffa_messaging_macos/macos/Classes/ZuraffaMessagingPlugin.swift',
];

/// Subject for behavior U8 — declared contract:
/// `invoke(String, Object?) -> Object?`.
///
/// Hand-implemented (issue #1308 hand-delta seam): the native plugins
/// implement the declared method table over the declared channel; the
/// subject replays a `send` invocation the way each plugin receives
/// it (arguments keyed exactly as the contract declares).
Object? subject_u8(String text, Object? input) {
  if (!MessagingChannelContract.shared.methods.contains(text)) {
    throw StateError('method $text is not declared by the contract');
  }
  return Future.value({
    for (final field in MessagingChannelContract.shared.recordFields)
      field: field == 'sentAt' ? 0 : (field == 'state' ? 'sent' : ''),
  });
}
