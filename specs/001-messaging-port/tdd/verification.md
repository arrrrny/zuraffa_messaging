# TDD Verification — feature `001-messaging-port`

Generated fresh by `zfa tdd verify --feature 001-messaging-port`.

## Gate

- gate: `pass`

## Mutation buckets (FR-014)

- killed: 60
- survived: 0
- timed_out: 0

## Behavior scope (FR-018)

- `A1` — traces: `AC-1`
- `A2` — traces: `AC-2`
- `A3` — traces: `AC-3`
- `A4` — traces: `AC-4`
- `A5` — traces: `AC-5`
- `A6` — traces: `AC-6`
- `A7` — traces: `AC-7`
- `A8` — traces: `AC-8`
- `A9` — traces: `AC-9`
- `A10` — traces: `AC-10`
- `U1` — traces: `FR-001, MessageTransport.send`
- `U2` — traces: `FR-002, MessageTransport.send, Message`
- `U3` — traces: `FR-003, MessageTransport.acknowledge`
- `U4` — traces: `FR-004, MessagingService.send`
- `U5` — traces: `FR-005, MessagingService.send, MessageTransport.send`
- `U6` — traces: `FR-006, MessagingService.send`
- `U7` — traces: `FR-007, MessagingService.markRead`
- `U8` — traces: `FR-008, MessagingService.register`
- `U9` — traces: `FR-009, Message`

## Behavior kinds (issue #1376)

- presence: 0
- absence: 0
- route-outcome: 0
- enabled-state: 0
- sequence: 0

- `A1` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- `A2` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- `A3` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- `A4` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- `A5` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- `A6` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- `A7` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- `A8` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- `A9` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- `A10` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart
- `U1` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart
- `U2` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart
- `U3` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart
- `U4` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart
- `U5` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart
- `U6` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart
- `U7` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart
- `U8` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart
- `U9` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart

## Restoration (FR-021)

- restoration_verified: true
- restoration_scope_count: 19
- restoration_scope (subjects only, never tests):
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a10_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a1_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a2_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a3_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a4_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a5_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a6_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a7_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a8_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a9_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u1_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u2_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u3_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u4_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u5_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u6_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u7_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u8_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u9_subject.dart`

## Repro diagnostics (FR-020, non-sensitive)

- runner_command: `dart run mutation_test`
- exit_code: 0
- elapsed_seconds: 357
- report_path: `/Users/arrrrny/Developer/zuraffa_messaging/.dart_tool/zfa/tdd-verify-report/mutation-test-report.md`
- preflight_scope_ran (bug #924, per-behavior):
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart`

## Mutation run

- mutation_was_run: true
- mutation_score: 1.0000

## Evidence binding (bug #837)

- spec_hash: 2ec78941f9a1cbfc3f71b557d9de64f7f9c4a27e76a322acae28d0ae4fcd5f63
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a10_subject.dart` 0114b7358c34234d8ce002980b617a7d68bbf5c5197c32fd0e527fdd9e1f8368
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a1_subject.dart` 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a2_subject.dart` 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a3_subject.dart` 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a4_subject.dart` e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a5_subject.dart` 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a6_subject.dart` eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a7_subject.dart` 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a8_subject.dart` e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a9_subject.dart` ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u1_subject.dart` 2ff37813bc95a42b5bb469228d130cc489b1e73de898c573bb37890541aa6c10
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u2_subject.dart` 5f5f344377f1738efbb23ae4c3424ce0ed341425ad5855981810549de709d316
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u3_subject.dart` f491c812fe785f69f4a3ebecbd2b0db08a515d355bb85ac862679268c86690c3
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u4_subject.dart` a4e074de923f6df2597f9b967f37e9451afd21de16504e1c1ed0ad2d1bf95bb0
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u5_subject.dart` 7cb0a4282d762aa208e0db4dd6444478003e9ed036af20f19ebf83504f249368
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u6_subject.dart` 230a0b56e3b2d06b7dd6c2eb6060e547b8fa4b3f657f10b659c75e46625c9f4c
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u7_subject.dart` 80e60f6446bb327b1aff6d9af68a17931f7a810894379ea5315b9d6bf8bf6334
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u8_subject.dart` 5d3e403ee0cf75b6830c4e2be41bb310a3d6615a435f5c5d15b6e788c2e12de7
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/u9_subject.dart` 856d45c5411a416670d63e4cf4ea11947bf9b59419c798a45dd8a51501fd9246
