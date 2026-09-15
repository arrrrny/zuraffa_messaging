// GENERATED STUB — `zfa tdd gen U1` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U1
// source_criterion: FR-001, MessagingBridge.invoke
// description: The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`.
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

/// Subject for behavior U1 — declared contract:
/// `invoke(String, Object?) -> Object?`.
///
/// Throws [UnimplementedError] until the real implementation lands.
/// The scripted bridge the U-row subjects drive: records every
/// invocation and replays the scripted reply or failure.
class ScriptedBridge implements MessagingBridge {
  final List<({String method, Object? arguments})> calls = [];
  Object? Function(String method, Object? arguments) script;

  ScriptedBridge(this.script);

  @override
  Future<Object?> invoke(String method, Object? arguments) async {
    calls.add((method: method, arguments: arguments));
    return script(method, arguments);
  }
}

final ScriptedBridge bridge = ScriptedBridge((method, arguments) => null);

/// Subject for behavior U1 — declared contract:
/// `invoke(String, Object?) -> Object?`.
///
/// Hand-implemented (issue #1308 hand-delta seam): drives the scripted
/// [bridge] through the real [MessagingBridge] seam.
Object? subject_u1(String text, Object? input) {
  return bridge.invoke(text, input);
}
