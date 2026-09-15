// GENERATED STUB — `zfa tdd gen U9` (spec 044-test-tdd-generation).
//
// behavior_id: U9
// source_criterion: FR-009, Message
// description: Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.
//
// This is a MINIMAL COMPILABLE STUB. It compiles cleanly (FR-011) but
// does NOT satisfy the behavior described above — the paired test will
// fail on first execution with an assertion-level failure (honest red).
// Replace this stub body with real implementation to make the test pass.
//
// The subject name is derived from the behavior id (`subject_u1`) and is
// deliberately snake_cased — the generator KNOWS the name it emits, so
// the lint its shape provably trips is suppressed here rather than
// renaming the contract surface (issue #1035).
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Subject for behavior U9.
///
/// Hand-implemented (issue #1308 hand-delta seam): constructs the
/// fully-populated [Message] the entity-contract assertions
/// round-trip, copy, and compare.
Message subject_u9() => Message(
  id: 'msg-sms-0',
  senderId: 'app',
  recipientId: '+15550001111',
  subject: 'Code',
  body: 'Code 1234',
  sentAt: 1725888000000,
  state: MessageDeliveryState.sent,
);
