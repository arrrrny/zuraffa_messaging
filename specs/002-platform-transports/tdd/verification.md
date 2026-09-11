# TDD Verification — feature `002-platform-transports`

Generated fresh by `zfa tdd verify --feature 002-platform-transports`.

## Gate

- gate: `pass`

## Mutation buckets (FR-014)

- killed: 111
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
- `U1` — traces: `FR-001, MessagingBridge.invoke`
- `U2` — traces: `FR-002, BridgeTransport.send, Message`
- `U3` — traces: `FR-003, BridgeTransport.send`
- `U4` — traces: `FR-004, BridgeTransport.acknowledge`
- `U5` — traces: `FR-005, BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset`
- `U6` — traces: `FR-006, BridgeTransport.send, Message`
- `U7` — traces: `FR-007, MessagingBridge.invoke`
- `U8` — traces: `FR-008, MessagingBridge.invoke`

## Behavior kinds (issue #1376)

- presence: 0
- absence: 0
- route-outcome: 0
- enabled-state: 0
- sequence: 0

- `A1` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart
- `A2` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart
- `A3` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart
- `A4` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart
- `A5` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart
- `A6` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart
- `A7` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart
- `A8` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart
- `A9` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart
- `U1` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart
- `U2` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart
- `U3` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart
- `U4` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart
- `U5` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart
- `U6` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart
- `U7` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart
- `U8` — not traced: no scenario-assertions header in /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart

## Restoration (FR-021)

- restoration_verified: true
- restoration_scope_count: 17
- restoration_scope (subjects only, never tests):
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a1_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a2_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a3_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a4_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a5_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a6_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a7_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a8_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a9_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u1_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u2_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u3_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u4_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u5_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u6_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u7_subject.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u8_subject.dart`

## Repro diagnostics (FR-020, non-sensitive)

- runner_command: `dart run mutation_test`
- exit_code: 0
- elapsed_seconds: 1133
- report_path: `/Users/arrrrny/Developer/zuraffa_messaging/.dart_tool/zfa/tdd-verify-report/mutation-test-report.md`
- preflight_scope_ran (bug #924, per-behavior):
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a1_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a2_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a3_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a4_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a5_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a6_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a7_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a8_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/a9_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u1_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u2_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u3_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u4_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u5_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u6_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u7_test.dart`
  - `/Users/arrrrny/Developer/zuraffa_messaging/test/tdd/002-platform-transports/u8_test.dart`

## Mutation run

- mutation_was_run: true
- mutation_score: 1.0000

## Evidence binding (bug #837)

- spec_hash: a44b98922d35c0844b2729a4bab92ce726ac5e48f307619fc8f5da17370a4446
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a1_subject.dart` 69faf2c7e251184da9b4b9987ea48f42e510cd7003d5bc5305695905d1548f1a
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a2_subject.dart` af7e96f043679822d805914bbf47edbc3421607e44e6a4ccabb51fd7e73fbd1d
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a3_subject.dart` b085992cc77809b26c6f33f698ea22ea32d9dec29e43118c5471f0c43af98502
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a4_subject.dart` ecdd1c56290c0fa0fbbec33f3d297027429e7c41424aa3cf3a737abdb39e6e46
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a5_subject.dart` 792e30fdb73fff72c86d98082e5ff9a0a7eb309e5defaa41887287830f2d4ace
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a6_subject.dart` b63162ad07f92ffc246536259721d112bd7bbf3fc5c16904c681127678145e7a
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a7_subject.dart` 4007f4109111d6cb2df27e14b14c7a9ed93106c564d7f9a99c77bf6068c0b80a
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a8_subject.dart` 0e2fb719d3cae8ef4a857cb09dd25f80d7d7b7b93a92bed47fca3fb4e8c5f2df
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/a9_subject.dart` 8ed5b6e776cc8962f8f41acb56c66109396d902388864c4863267e6485f5d7db
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u1_subject.dart` 381e0a0e832f2513f9c90346cbc536b60b8b1108dbab8fe084e194d2191aa332
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u2_subject.dart` 2cf77a077d28d2e4736b5c589eb03b66d711697fcd3f8ecd4d68c06965399bc6
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u3_subject.dart` 6d786c48c9bf66d0ba4ab2439f95513349064ba4d09a60b57bbc8be5222410f0
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u4_subject.dart` 5fae8a068095c10be31d727d51c57402fb048ba34a4e56bc30b07dc10e30ed16
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u5_subject.dart` 82b5eda1c1f7b90e0a65ab0f1aba56b0f3c447a0526d15f8a67b909b186594f6
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u6_subject.dart` dcdfcf2ad27523eea42345b2cd09235f0759d06e5179c6bb39eacf0af128a6b5
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u7_subject.dart` 0c7aff2f60ec034b84940980ceb3393c6d811498a9574739a0403ef2a5ae2f36
- subject_hash: `/Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/002-platform-transports/u8_subject.dart` fb482e1bbec4c7847f80946d1fb1888e9ef3ec561f87f721f00abf156bddacb3
