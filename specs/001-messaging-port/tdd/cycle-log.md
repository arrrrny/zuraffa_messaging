# Cycle Log: 001-messaging-port

Append only. Newest last. Every entry's `red` block is the evidence that the
test existed and was observed failing before the behavior was counted. The
feature is brownfield — the port shipped with `9be59e3` carrying 9 tests — so
every cycle below is additive gap coverage whose honest red is established
with a deliberate mutant injected into the subject, observed failing via the
profile's single command (`dart test test/messaging_suite_test.dart
--plain-name "<id>:"`), then reverted. Machine-readable matrix:
`tdd/mutant-run.md` (14/14 KILLED, 0 SURVIVED).

## Baseline

- suite: `dart test` -> 10 passed (9 shipped `test/messaging_test.dart` +
  init's bootstrap smoke)
- dependency state: resolves on a fresh clone (single path dep `../zuraffa`;
  the version-solve conflict seen in `zuraffa_auth` does not apply here).
  `mutation_test: ^1.8.0` was already pinned on master by the maintainer
  following zuraffa#755 — confirmed, no change needed.
- baseline artifacts carried the inherited generator defects (stray-quote
  profile bullets + `--name` Keys, per zuraffa#756; pubspec blank-line
  splicing, per zuraffa#755): repaired first — see the repo's misfire issue;
  the repair commit precedes this feature's commits.
- after repair: `dart pub get` resolves, `dart analyze` clean,
  `dart test` -> 10 passed, commit `c905bca` tree
- recorded: cycle 0, before any change

## Cycle 1: U1 — OutboundMessage const defaults (FR-001)

- test: `test/messaging_suite_test.dart::OutboundMessage defaults (FR-001) U1` (new)
- red: passed on first run — brownfield additive coverage. Deliberate
  mutant: the `subject` default degraded to `'no-subject'` — minimal send
  sites no longer observe an empty subject, the test failed. Reverted.
- green: no implementation change required.
- refactor: none needed.
- commit: this feature's TDD commit (test+evidence co-change)

## Cycle 2: U2 — deterministic per-instance id sequence (FR-002)

- red: passed on first run. Mutant: `${_sequence++}` strengthened to
  `${++_sequence}` — the first id became `msg-sms-1`, the test failed.
  Reverted.
- green: no implementation change.

## Cycle 3: U3 — verbatim field mapping (FR-002)

- red: passed on first run. Mutant: `senderId: message.senderId` degraded
  to `'unknown'` — the mapping lost the sender, the test failed. Reverted.
- green: no implementation change.

## Cycle 4: U4 — best-effort recorder acknowledge (FR-003)

- red: passed on first run. Mutant: `acknowledge` flipped to
  `return false` — receipts no longer applied, the test failed. Reverted.
- green: no implementation change.

## Cycle 5: U5 — verbatim undeliverable + clean history (FR-005)

- red: passed on first run. Mutant: `send` swallowed
  `MessagingException` and returned a synthesized failed `Message` — no
  exception surfaced and the history grew, the test failed. Reverted.
- green: no implementation change.

## Cycle 6: U6 — verbatim arbitrary exceptions (FR-005)

- red: passed on first run. Mutant: `send` converted every transport
  failure to `MessagingException.noTransport` — the scripted
  `StateError` was wrapped, the test failed. Reverted.
- green: no implementation change.

## Cycle 7: U7 — send identity (FR-005)

- red: passed on first run. Mutant: `send` returned `sent.copyWith()` —
  an equal-but-distinct instance, the identity assertions failed.
  Reverted.
- green: no implementation change.

## Cycle 8: U8 — unmodifiable history snapshot (FR-006)

- red: passed on first run. Mutant: the `history` getter dropped
  `List.unmodifiable` — external mutation succeeded and earlier snapshots
  observed later sends, the test failed. Reverted.
- green: no implementation change.

## Cycle 9: U9 — unmodifiable channels snapshot (FR-006)

- red: passed on first run. Mutant: the `channels` getter returned the
  live keys view — an earlier snapshot observed later registrations, the
  test failed. Reverted.
- green: no implementation change.

## Cycle 10: U10 — non-conforming receipt ids (FR-007)

- red: passed on first run. Mutant: the unknown-transport guard flipped
  to `return true` — prefix-less history ids were acknowledged, the test
  failed. Reverted.
- green: no implementation change.

## Cycle 11: U11 — prefix routing to the current transport (FR-007)

- red: passed on first run. Mutant: the routing filter weakened to
  `startsWith('msg-')` — the receipt went to the first registered
  transport instead of the current one for the channel, the test failed.
  Reverted.
- green: no implementation change.

## Cycle 12: U12 — lazy singleton composition root (FR-008)

- red: passed on first run. Mutant: `registerLazySingleton` degraded to
  `registerFactory` — repeated resolution yielded distinct instances, the
  test failed. Reverted.
- green: no implementation change.

## Cycle 13: U13 — delivery-state vocabulary (FR-009)

- red: passed on first run. Mutant: the `read` state renamed to `seen` —
  the vocabulary no longer matched the documented lifecycle, the test
  failed. Reverted.
- green: no implementation change.

## Cycle 14: U14 — Message entity contracts (FR-009)

- red: passed on first run. Mutant (generated `message.g.dart`): `toJson`
  mapped `'sentAt': 0` — the round-trip lost the timestamp, the test
  failed. Reverted.
- green: no implementation change. Suite `dart test` -> 24 passed
  (10 baseline + 14 additive), `dart analyze` clean.
## Cycle: A1 (red)

- behavior: A1
- kind: red
- classification: assertionFailure
- evidence: A1 (AC-1) A1 — each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.
- subject-hash: 8fa26b535974ab6c36bbaa355e64f0222020e22aa96422de6119718418588767
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 1
- at: 2026-09-09T18:26:44.414770Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:03 +0 -1: A1 (AC-1) A1 — each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a1 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a1_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart -p vm --plain-name 'A1 (AC-1) A1 — each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 4a7d13e17a1d6662606ec390fc2918c1a64ed9d9de0f43c4bf8cf362a97ec841

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: e28c076cfd8f85a24d402943b9738248daf9ca9429d07f3758a16e3f9d41884b
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T18:30:17.931177Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa/bin/zfa.dart tdd wire A1 --entity Message --feature 001-messaging-port
    exit: 0
    purpose: wire subject of behavior A1 to entity Message
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build generated code for behavior A1
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4a7d13e17a1d6662606ec390fc2918c1a64ed9d9de0f43c4bf8cf362a97ec841
- hash: 34a757ab2b9bf0f8a77cbec9001768a1a39bb38a143c0ad01c207d0aebc5ee88

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test "test/tdd/001-messaging-port/a1_test.dart"`
- exit: 0
- at: 2026-09-09T18:32:37.434814Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
00:00 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:01 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:02 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:03 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:03 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:03 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:03 +1: All tests passed!
re-proof: scoped (1 covering test(s) for 1 changed file(s); spec 069 T001 — the full gate runs at feature completion + nightly)
receipts refreshed: 1 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/tdd/001-messaging-port/a1_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: genesis
- hash: f9bc9323363fa583534f520248bfa3d8a2d8271519af44e65ece897a2ce8b064

## Cycle: A2 (red)

- behavior: A2
- kind: red
- classification: assertionFailure
- subject-hash: 9d69812e0e740368c67a8c5ec8642ac65562e4989c56cd66303c27728b839b68
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 1
- at: 2026-09-09T18:33:56.905022Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +0 -1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown. [E]                                                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a2 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a2_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart -p vm --plain-name 'A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 19f55290fe58b2a208f8d52ca38a9b51f5624c942a051283b7d952c074d6bc3c

## Cycle: A3 (red)

- behavior: A3
- kind: red
- classification: assertionFailure
- subject-hash: a45a68ebd56bd7772fb9c436a32ffc95473302485b664137d3518e64da5cc1bb
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 1
- at: 2026-09-09T18:36:09.881852Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:00 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:00 +0 -1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history. [E]        
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a3 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a3_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart -p vm --plain-name 'A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 8008542232c9a6f071b9623034042b3b56b1d9fa67f3c2436ac7a54ceffb5fa8

## Cycle: A4 (red)

- behavior: A4
- kind: red
- classification: assertionFailure
- subject-hash: fd0077e8a2edce800b8fe46c793ff4dc5eb0cbba4dbdc06c956bf61ff40ecfd2
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 1
- at: 2026-09-09T18:38:01.131990Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:00 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:00 +0 -1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true. [E]                                                         
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a4 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a4_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart -p vm --plain-name 'A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: deaec8ab4ad39131351e2af6edbeeabaf935cc9e08131ae0418cb74eb12d8651

## Cycle: A5 (red)

- behavior: A5
- kind: red
- classification: assertionFailure
- subject-hash: 116b6282bbdefe37583ac279d40ead201953ec1bf0b243ee120dc268f2e8f156
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 1
- at: 2026-09-09T18:39:21.049486Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:00 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:00 +0 -1: A5 (AC-5) A5 — it completes false without touching any transport. [E]                                                                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a5 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a5_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart -p vm --plain-name 'A5 (AC-5) A5 — it completes false without touching any transport.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 22f739de2441f9b1ac39a1de5a65331aa7b2f863d3fb0e59fab6c9be7d52db3b

## Cycle: A6 (red)

- behavior: A6
- kind: red
- classification: assertionFailure
- subject-hash: 70bb155a3ba650ebd0e4d08da370b040f4126002503e61045b6c8e8d7a18bd80
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 1
- at: 2026-09-09T18:41:04.164384Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:00 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:00 +0 -1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations. [E]                                                          
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a6 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a6_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart -p vm --plain-name 'A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: b4f16337220146dead4db732a54b876821b00919b747b66827413c76cacc45c9

## Cycle: A7 (red)

- behavior: A7
- kind: red
- classification: assertionFailure
- subject-hash: f4be57273084ff6ddec5947669a85581eda2be2f11555f1457a0203df5b02ddd
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 1
- at: 2026-09-09T18:42:42.814843Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +0 -1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key. [E]                                                                   
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a7 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a7_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart -p vm --plain-name 'A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: b360bc43d15ac0071ac859bb49eb80529ed3ef33543f55d7d3f4bf7b4b8a3891

## Cycle: A8 (red)

- behavior: A8
- kind: red
- classification: assertionFailure
- subject-hash: d87080b70d4d9c4e127f58fd5f2dd2940295c411fb786a9b33dfdc483de2d974
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 1
- at: 2026-09-09T18:44:17.764724Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:00 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:00 +0 -1: A8 (AC-8) A8 — both resolutions yield the identical instance. [E]                                                                                                                         
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a8 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a8_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart -p vm --plain-name 'A8 (AC-8) A8 — both resolutions yield the identical instance.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 7a158e4da9272d962502dcd5126b27b5764db51327eb8873445f7a26e8534d07

## Cycle: A9 (error)

- behavior: A9
- kind: error
- outcome: error
- criterion: AC-9
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa/bin/zfa.dart tdd gen A9 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging`
- exit: 254
- at: 2026-09-09T18:45:39.256441Z
- output:
```
../zuraffa/lib/src/commands/mcp_command.dart:133:8: Error: No named parameter with the name 'stdoutEncoding'.
    ], stdoutEncoding: utf8);
       ^^^^^^^^^^^^^^
org-dartlang-sdk:///sdk/lib/_internal/vm/bin/process_patch.dart:24:26: Context: Found this candidate, but the arguments don't match.
  static Future<Process> start(
                         ^^^^^
../zuraffa/lib/src/commands/mcp_command.dart:172:31: Error: Expected 0 type arguments.
      return completer.future.timeout<Map<String, dynamic>>(
                              ^
```

- schema: 1
- prev-hash: genesis
- hash: b9cb4f96637186ec033ad9e67c45866a2c353be70c44b31e5ed748d28b853b8a

## Cycle: A9 (red)

- behavior: A9
- kind: red
- classification: assertionFailure
- subject-hash: e4bba63168263d00cd5b1f26807ea6202f8b90f934b9a880bf6d89c3b0bfe166
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 1
- at: 2026-09-09T18:54:29.420522Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:01 +0 -1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist. [E]                                                  
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a9 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a9_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart -p vm --plain-name 'A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: b9cb4f96637186ec033ad9e67c45866a2c353be70c44b31e5ed748d28b853b8a
- hash: da403c6f55c92929d1b40fc9431c42e8926f97c8f4cd54c2d9409bab429ec1a0

## Cycle: A6 (error)

- behavior: A6
- kind: error
- outcome: failed
- criterion: AC-6
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa/bin/zfa.dart tdd make A6 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/001-messaging-port/tdd/run-baseline.json`
- exit: 254
- at: 2026-09-09T19:07:16.126695Z
- output:
```
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:205:3: Error: Getters, setters and methods can't be declared to be 'const'.
Try removing the 'const' keyword.
  const SocketFailure(this.message);
  ^^^^^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:204:7: Error: The non-abstract class '_SocketFailure' is missing implementations for these members:
 - _SocketFailure.SocketFailure
Try to either
 - provide an implementation,
 - inherit an implementation from a superclass or mixin,
 - mark the class as abstract, or
 - provide a 'noSuchMethod' implementation.
class _SocketFailure implements Exception {
      ^^^^^^^^^^^^^^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:205:9: Context: '_SocketFailure.SocketFailure' is defined here.
  const SocketFailure(this.message);
        ^^^^^^^^^^^^^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:101:35: Error: Too many positional arguments: 0 allowed, but 1 found.
Try removing the extra positional arguments.
        throw const _SocketFailure('offline: connection refused');
                                  ^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:204:7: Context: The class '_SocketFailure' has a constructor that takes no arguments.
class _SocketFailure implements Exception {
      ^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:106:35: Error: Too many positional arguments: 0 allowed, but 1 found.
Try removing the extra positional arguments.
        throw const _SocketFailure('flap: connection reset by peer');
                                  ^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:204:7: Context: The class '_SocketFailure' has a constructor that takes no arguments.
class _SocketFailure implements Exception {
      ^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:205:23: Error: Field formal parameters can only be used in a constructor.
Try removing 'this.'.
  const SocketFailure(this.message);
                      ^^^^
../zuraffa/lib/src/plugins/sync/capabilities/simulate_sync_capability.dart:206:16: Error: Final field 'message' is not initialized.
Try to initialize the field in the declaration or in every constructor.
  final String message;
               ^^^^^^^
```

- schema: 1
- prev-hash: b4f16337220146dead4db732a54b876821b00919b747b66827413c76cacc45c9
- hash: d8272e45276f4880298442f37d3b6234ef6d3cd0da46d98b2aee1fd8fa2ed55a

## Cycle: A1 (red)

- behavior: A1
- kind: red
- classification: assertionFailure
- evidence: A1 (AC-1) A1 — each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.
- subject-hash: 8fa26b535974ab6c36bbaa355e64f0222020e22aa96422de6119718418588767
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 1
- at: 2026-09-09T19:23:39.326080Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +0 -1: A1 (AC-1) A1 — each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a1 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a1_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart -p vm --plain-name 'A1 (AC-1) A1 — each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 34a757ab2b9bf0f8a77cbec9001768a1a39bb38a143c0ad01c207d0aebc5ee88
- hash: 580947e5e36cdb26d168bd540166990acb26d99faa72102fc8d10c15737d92d7

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: e28c076cfd8f85a24d402943b9738248daf9ca9429d07f3758a16e3f9d41884b
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T19:27:41.150857Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd wire A1 --entity Message --feature 001-messaging-port
    exit: 0
    purpose: wire subject of behavior A1 to entity Message
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build generated code for behavior A1
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 580947e5e36cdb26d168bd540166990acb26d99faa72102fc8d10c15737d92d7
- hash: fee94bd3903c41c427dd4b72cb73083feb0211a25e098a241979a78c4a8f5af4

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test "test/tdd/001-messaging-port/a1_test.dart"`
- exit: 0
- at: 2026-09-09T19:30:36.764984Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
00:00 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:01 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:02 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:03 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:04 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:05 +0: loading test/tdd/001-messaging-port/a1_test.dart                                                                                                                                             
00:05 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:05 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:05 +1: All tests passed!
re-proof: scoped (1 covering test(s) for 1 changed file(s); spec 069 T001 — the full gate runs at feature completion + nightly)
receipts refreshed: 1 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/tdd/001-messaging-port/a1_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: f9bc9323363fa583534f520248bfa3d8a2d8271519af44e65ece897a2ce8b064
- hash: 18c53e30f7c2e7d3be7c946896143b2e32e3319eeeb972a0d949b20a564c432b

## Cycle: A2 (red)

- behavior: A2
- kind: red
- classification: assertionFailure
- subject-hash: 9d69812e0e740368c67a8c5ec8642ac65562e4989c56cd66303c27728b839b68
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 1
- at: 2026-09-09T19:32:55.179481Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +0 -1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown. [E]                                                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a2 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a2_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart -p vm --plain-name 'A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 19f55290fe58b2a208f8d52ca38a9b51f5624c942a051283b7d952c074d6bc3c
- hash: 84dc9d2edf6b4496207ac873161d912e0bf6516291ba31956a1781dc338aff92

## Cycle: A3 (red)

- behavior: A3
- kind: red
- classification: assertionFailure
- subject-hash: a45a68ebd56bd7772fb9c436a32ffc95473302485b664137d3518e64da5cc1bb
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 1
- at: 2026-09-09T19:35:59.237892Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +0 -1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history. [E]        
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a3 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a3_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart -p vm --plain-name 'A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 8008542232c9a6f071b9623034042b3b56b1d9fa67f3c2436ac7a54ceffb5fa8
- hash: c6b1a58ff591c6068d02ba0eefb50f1ce6dc9f5d83a2117fa9a65bbd0963e2f4

## Cycle: A4 (red)

- behavior: A4
- kind: red
- classification: assertionFailure
- subject-hash: fd0077e8a2edce800b8fe46c793ff4dc5eb0cbba4dbdc06c956bf61ff40ecfd2
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 1
- at: 2026-09-09T19:39:28.434626Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:02 +0 -1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true. [E]                                                         
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a4 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a4_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart -p vm --plain-name 'A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: deaec8ab4ad39131351e2af6edbeeabaf935cc9e08131ae0418cb74eb12d8651
- hash: ad2be208a8ba9cfa433ec7c852b3ffbb09757c0b41d5658d4d8be1ddc7c8251f

## Cycle: A5 (red)

- behavior: A5
- kind: red
- classification: assertionFailure
- subject-hash: 116b6282bbdefe37583ac279d40ead201953ec1bf0b243ee120dc268f2e8f156
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 1
- at: 2026-09-09T19:42:40.356089Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:00 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:00 +0 -1: A5 (AC-5) A5 — it completes false without touching any transport. [E]                                                                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a5 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a5_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart -p vm --plain-name 'A5 (AC-5) A5 — it completes false without touching any transport.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 22f739de2441f9b1ac39a1de5a65331aa7b2f863d3fb0e59fab6c9be7d52db3b
- hash: b1cbf05a766952a01c1376c5c2ba7535469af25103532b4c22e6b6dd6c09235c

## Cycle: A6 (red)

- behavior: A6
- kind: red
- classification: assertionFailure
- subject-hash: 70bb155a3ba650ebd0e4d08da370b040f4126002503e61045b6c8e8d7a18bd80
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 1
- at: 2026-09-09T19:45:10.077104Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:01 +0 -1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations. [E]                                                          
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a6 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a6_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart -p vm --plain-name 'A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: d8272e45276f4880298442f37d3b6234ef6d3cd0da46d98b2aee1fd8fa2ed55a
- hash: 985ec5a9ac54ca33d920efa04543ae09e7a7ac1d8347f0f04ac3a827fb605645

## Cycle: A7 (red)

- behavior: A7
- kind: red
- classification: assertionFailure
- subject-hash: f4be57273084ff6ddec5947669a85581eda2be2f11555f1457a0203df5b02ddd
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 1
- at: 2026-09-09T19:46:55.848892Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:00 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +0 -1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                       
00:01 +0 -1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key. [E]                                                                   
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a7 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a7_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart -p vm --plain-name 'A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: b360bc43d15ac0071ac859bb49eb80529ed3ef33543f55d7d3f4bf7b4b8a3891
- hash: 9204a2809fe77366585625415b0b3bfc68d54640e78ed2fbd8e59da0f97f3170

## Cycle: A8 (red)

- behavior: A8
- kind: red
- classification: assertionFailure
- subject-hash: d87080b70d4d9c4e127f58fd5f2dd2940295c411fb786a9b33dfdc483de2d974
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 1
- at: 2026-09-09T19:49:58.514310Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +0 -1: A8 (AC-8) A8 — both resolutions yield the identical instance. [E]                                                                                                                         
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a8 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a8_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart -p vm --plain-name 'A8 (AC-8) A8 — both resolutions yield the identical instance.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 7a158e4da9272d962502dcd5126b27b5764db51327eb8873445f7a26e8534d07
- hash: 576206e9fcd47aa9fee3511769339be6458dcaf46248ee24c61335ad4b466eba

## Cycle: A9 (red)

- behavior: A9
- kind: red
- classification: assertionFailure
- subject-hash: 5ff6400506c350a84a0ac9b3a0e631b1e022b6031313da06b34de2b22778c762
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 1
- at: 2026-09-09T19:52:30.235044Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:00 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:00 +0 -1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist. [E]                                                  
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a9 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/a9_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart -p vm --plain-name 'A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: da403c6f55c92929d1b40fc9431c42e8926f97c8f4cd54c2d9409bab429ec1a0
- hash: 6121b382565619fa601225d16e04b174a1b51cc27e69ed18bb2abd0fee2d9f03

## Cycle: A10 (red)

- behavior: A10
- kind: red
- classification: assertionFailure
- subject-hash: 240a297b52f105ee862b3e7f4f1a28748c02cc5286bb8109591fd48eeb4edee1
- criterion: AC-10
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart --plain-name "every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based."`
- exit: 1
- at: 2026-09-09T19:54:13.181169Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:01 +0: A10 (AC-10) A10 — every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based.                                                                
00:01 +0 -1: A10 (AC-10) A10 — every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based. [E]                                                         
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a10 not implemented>
  
  package:matcher                                 expect
  test/tdd/001-messaging-port/a10_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart -p vm --plain-name 'A10 (AC-10) A10 — every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 54b027fdade36c1caa0a42d041aead25608bec163cf144dd9a3e6a40f61ee192

## Cycle: U1 (red)

- behavior: U1
- kind: red
- classification: assertionFailure
- evidence: U1 (FR-001, MessageTransport.send) U1 — `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body.
- subject-hash: 6fade8352a6cf358dd93aa6efab08e6b54c42948c15a123f0f5b64588ec1d5db
- criterion: FR-001, MessageTransport.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart --plain-name "`OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body."`
- exit: 1
- at: 2026-09-09T19:56:21.642648Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:00 +0: U1 ... MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. 
00:00 +0 -1: U1 (FR-001, MessageTransport.send) U1 — `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u1 (declared param 0: OutboundMessage)>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u1_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart -p vm --plain-name 'U1 (FR-001, MessageTransport.send) U1 — `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body.'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 469c15a4cd0198466b6532257841e0e7448727ec2ca8eab3623b336468d670fd

## Cycle: A1 (error)

- behavior: A1
- kind: error
- outcome: subject-drift
- criterion: AC-1
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd make A1 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/001-messaging-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T20:00:54.744370Z
- output:
```
zfa tdd make: behavior A1
   feature: 001-messaging-port
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
zfa tdd make: behavior "A1" — the target test already passes, but the subject file at /Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a1_subject.dart no longer matches the shape the certified green evidence captured (issue #1036): a skip here would certify green on a subject the red evidence never exercised — the born-green placeholder class.
   certified green evidence subject-hash: e28c076cfd8f85a24d402943b9738248daf9ca9429d07f3758a16e3f9d41884b
   current subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
--> fix: restore the subject to its certified shape (git checkout /Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a1_subject.dart), or — when the subject was hand-implemented and the passing test genuinely exercises it — re-certify the transition with `zfa tdd verify-red A1 --re-certify` (issue #1162), then re-run make.
make: behavior=A1 outcome=subject-drift feature=001-messaging-port
```

- schema: 1
- prev-hash: fee94bd3903c41c427dd4b72cb73083feb0211a25e098a241979a78c4a8f5af4
- hash: c1e2e36ba8058d178dab6990d249fd437da981f5104bedbdf7ffd2479fa59b23

## Cycle: A1 (green)

- behavior: A1
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T20:04:46.358917Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c1e2e36ba8058d178dab6990d249fd437da981f5104bedbdf7ffd2479fa59b23
- hash: c4b66c0bf2791f0a35c80a2082aa62ffb6a304a6858ca9a6117db1569da93b6b

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T20:08:09.674552Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:06 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:06 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:06 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c4b66c0bf2791f0a35c80a2082aa62ffb6a304a6858ca9a6117db1569da93b6b
- hash: ebea1b5d8920035de9a9c3e18bc35a6bfb11c666979bc80f0a18f6a959366450

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 2ff37813bc95a42b5bb469228d130cc489b1e73de898c573bb37890541aa6c10
- criterion: FR-001, MessageTransport.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart --plain-name "`OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body."`
- exit: 0
- at: 2026-09-09T20:15:15.212552Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:12 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:13 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:14 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:14 +0: U1 ... MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. 
00:14 +1: U1 ... MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. 
00:14 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 469c15a4cd0198466b6532257841e0e7448727ec2ca8eab3623b336468d670fd
- hash: bad2c2bf4d50200fcd4ff6929bb7e3df3fe57b327421799f4b72ca425f326f92

## Cycle: U2 (red)

- behavior: U2
- kind: red
- classification: assertionFailure
- evidence: U2 (FR-002, MessageTransport.send, Message) U2 — `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.
- subject-hash: df10142fa7b5673bfe053aa0862d90b5e9fa72516a8f9d79822a26ec5e3c523e
- criterion: FR-002, MessageTransport.send, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart --plain-name "`InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing."`
- exit: 1
- at: 2026-09-09T20:16:32.735894Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:03 +0: U2 ... from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.       
00:03 +0 -1: U2 (FR-002, MessageTransport.send, Message) U2 — `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u2 (declared param 0: OutboundMessage)>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u2_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart -p vm --plain-name 'U2 (FR-002, MessageTransport.send, Message) U2 — `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 4af44c3d04b9911547cd5357577f6ea4c193e328de0600d8b14f82f2f98149c9

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T20:21:44.489343Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ebea1b5d8920035de9a9c3e18bc35a6bfb11c666979bc80f0a18f6a959366450
- hash: 3db2b963a6727db789aa1dd7400779dbcef95ea6e862d3775246b1d3806a8446

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: a1a7189f5f8115fb690b0ee34f99ccdf74a450e25a5223b064771721e481fbf6
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T20:23:23.890596Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:08 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:08 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:08 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A2 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A2 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A2
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 84dc9d2edf6b4496207ac873161d912e0bf6516291ba31956a1781dc338aff92
- hash: 7489d533291fc6ebb2397dd41bd70334fb380ab7802f5a6dd65f5a6baddf6161

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: ac6209ced6961e3f8dafe9fa3269240334fd480657e768a890ba463dc1d84a13
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T20:25:14.653538Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:12 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:13 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:13 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:13 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:13 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A3 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A3 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A3
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: c6b1a58ff591c6068d02ba0eefb50f1ce6dc9f5d83a2117fa9a65bbd0963e2f4
- hash: 72784318c5c35b99773c69790aa684e2c3296cde0ccb35ce9b8b2298fd5a3de5

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: 606cc3cb8a25ec504fa16e8a816a6d7bf631740fd50f849828905190ae4a9280
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T20:27:06.401159Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:10 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:10 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:10 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A4 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A4 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A4
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: ad2be208a8ba9cfa433ec7c852b3ffbb09757c0b41d5658d4d8be1ddc7c8251f
- hash: 919f0540a2c7577b655a1fe58ef4c89b2339ad3be86438a7580042263cd2094c

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 70aa8cfd06badff9bd2741eb36ae73ab6fbbc854184c5937c852fbcbbbea0b22
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T20:29:22.169028Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:10 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:10 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:10 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A5 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A5 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A5
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: b1cbf05a766952a01c1376c5c2ba7535469af25103532b4c22e6b6dd6c09235c
- hash: 91b37206ca988901df726ccc74e26d79ce38328ea3674746c32c78f9f6c95ce3

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: 2914bb15b851de42a401dc64a5edb84808a9711fe4104c2242e28892855da034
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T20:31:56.292546Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:11 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:11 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:11 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A6 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A6 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A6
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 985ec5a9ac54ca33d920efa04543ae09e7a7ac1d8347f0f04ac3a827fb605645
- hash: a9662b74abc3b27a94a89f0d6c3ee85bdd6e7c41571e79d7c8c9ccfc599910b1

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 457a18b1a94e46948cebd551ec154669edba61f775a4140bf69179ae42bfb36c
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T20:34:31.681394Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:10 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:10 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:10 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A7 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A7 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A7
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 9204a2809fe77366585625415b0b3bfc68d54640e78ed2fbd8e59da0f97f3170
- hash: 0da3276a412675b18043c4f2853192429c0522a19363d3693ada6b5b432abbed

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: d878ea0059a0e6fd34382391e5100befb32cfc032230b23dae7d638eddb5ee90
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T20:37:16.971352Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:10 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:10 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:10 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A8 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A8 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A8
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 576206e9fcd47aa9fee3511769339be6458dcaf46248ee24c61335ad4b466eba
- hash: b6755537a7bb58ef34680240ad04ca2b98ca99e63735b8bb17ea451b912cb3bf

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: 5eab709153dd047960c29e3798ed2cc4da3d97d5d8e91f4fcdcacfceec11b393
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T20:39:50.131118Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:12 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:13 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:14 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:15 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:16 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:17 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:18 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:19 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:20 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:20 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:20 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:20 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A9 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A9 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A9
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 6121b382565619fa601225d16e04b174a1b51cc27e69ed18bb2abd0fee2d9f03
- hash: 085636fb25316c8100615cbf3d30e6b47ca5b320b102be20c30194ab34430fd1

## Cycle: A10 (green)

- behavior: A10
- kind: green
- subject-hash: 7fd0b9f7dbdf50d126c1246ea5c453f6a8e66b77bae83d5132e62325a4f20bb0
- criterion: AC-10
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart --plain-name "every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based."`
- exit: 0
- at: 2026-09-09T20:43:24.952577Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:12 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:13 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:14 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:15 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:16 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:17 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:18 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:19 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:20 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:21 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:22 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:23 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:24 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:24 +0: A10 (AC-10) A10 — every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based.                                                                
00:24 +1: A10 (AC-10) A10 — every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based.                                                                
00:24 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd compose A10 --feature 001-messaging-port
    exit: 0
    purpose: compose subject of behavior A10 against 1 green unit subject(s)
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build composed code for behavior A10
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 54b027fdade36c1caa0a42d041aead25608bec163cf144dd9a3e6a40f61ee192
- hash: 4aabd40accf327ae212f6d3cca44048d97b04b96dc6d0783ffd49d00124696fa

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: 5f5f344377f1738efbb23ae4c3424ce0ed341425ad5855981810549de709d316
- criterion: FR-002, MessageTransport.send, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart --plain-name "`InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing."`
- exit: 0
- at: 2026-09-09T20:44:24.185031Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u2_test.dart                                                                                                  
00:03 +0: U2 ... from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.       
00:04 +0: U2 ... from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.       
00:04 +1: U2 ... from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.       
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4af44c3d04b9911547cd5357577f6ea4c193e328de0600d8b14f82f2f98149c9
- hash: d6aac0c5f94a4a6a879f3465fd4906ddd76e53ffd89b6dfcd6b9d09bd3c99317

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test "test/tdd/001-messaging-port/a10_test.dart" "test/tdd/001-messaging-port/a2_test.dart" "test/tdd/001-messaging-port/a3_test.dart" "test/tdd/001-messaging-port/a4_test.dart" "test/tdd/001-messaging-port/a5_test.dart" "test/tdd/001-messaging-port/a6_test.dart" "test/tdd/001-messaging-port/a7_test.dart" "test/tdd/001-messaging-port/a8_test.dart" "test/tdd/001-messaging-port/a9_test.dart"`
- exit: 0
- at: 2026-09-09T20:46:52.319491Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +6: loading test/tdd/001-messaging-port/a7_test.dart                                                                                                                                             
00:06 +6: test/tdd/001-messaging-port/a7_test.dart: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                
00:06 +7: test/tdd/001-messaging-port/a7_test.dart: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                
00:06 +7: loading test/tdd/001-messaging-port/a8_test.dart                                                                                                                                             
00:06 +7: test/tdd/001-messaging-port/a8_test.dart: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                      
00:06 +8: test/tdd/001-messaging-port/a8_test.dart: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                      
00:06 +8: loading test/tdd/001-messaging-port/a9_test.dart                                                                                                                                             
00:06 +8: test/tdd/001-messaging-port/a9_test.dart: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.               
00:06 +9: test/tdd/001-messaging-port/a9_test.dart: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.               
00:06 +9: All tests passed!
re-proof: scoped (9 covering test(s) for 9 changed file(s); spec 069 T001 — the full gate runs at feature completion + nightly)
receipts refreshed: 9 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/tdd/001-messaging-port/a10_subject.dart, lib/tdd/001-messaging-port/a2_subject.dart, lib/tdd/001-messaging-port/a3_subject.dart, lib/tdd/001-messaging-port/a4_subject.dart, lib/tdd/001-messaging-port/a5_subject.dart, lib/tdd/001-messaging-port/a6_subject.dart, lib/tdd/001-messaging-port/a7_subject.dart, lib/tdd/001-messaging-port/a8_subject.dart, lib/tdd/001-messaging-port/a9_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: 18c53e30f7c2e7d3be7c946896143b2e32e3319eeeb972a0d949b20a564c432b
- hash: 63203889eca761162cece955b8dbeaa753eacc6cfd9d942f399a560e43335122

## Cycle: U3 (red)

- behavior: U3
- kind: red
- classification: assertionFailure
- evidence: U3 (FR-003, MessageTransport.acknowledge) U3 — `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics.
- subject-hash: 7537dc338eccff53aba3d3b2155a8c0c0d0b80b92e74edbcc708e78c8c429b1e
- criterion: FR-003, MessageTransport.acknowledge
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart --plain-name "`InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics."`
- exit: 1
- at: 2026-09-09T20:49:19.284464Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart                                                                                                  
00:04 +0: U3 ... U3 — `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics.         
00:04 +0 -1: U3 (FR-003, MessageTransport.acknowledge) U3 — `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics. [E]
  Expected: <Instance of 'bool'>
    Actual: UnimplementedError:<UnimplementedError: subject_u3 not implemented: acknowledge(String) -> bool>
     Which: is not an instance of 'bool'
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u3_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart -p vm --plain-name 'U3 (FR-003, MessageTransport.acknowledge) U3 — `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics.'

00:04 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 6ec97516e546d46e4af4954cfe68ac13924fda13eff30d0887a37eede24c9bbe

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: f491c812fe785f69f4a3ebecbd2b0db08a515d355bb85ac862679268c86690c3
- criterion: FR-003, MessageTransport.acknowledge
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart --plain-name "`InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics."`
- exit: 0
- at: 2026-09-09T20:52:10.983656Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u3_test.dart                                                                                                  
00:01 +0: U3 ... U3 — `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics.         
00:01 +1: U3 ... U3 — `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics.         
00:01 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd func U3 --feature 001-messaging-port
    exit: 0
    purpose: scaffold the plain-function function for behavior U3 from its description
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build generated code for behavior U3
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 6ec97516e546d46e4af4954cfe68ac13924fda13eff30d0887a37eede24c9bbe
- hash: 0a797c75b72ff201fd7b6a729b09d7b859eeaf497a66819e3b91fdf68f7b294f

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:54:44.258519Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:08 +33: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:08 +33: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:08 +34: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:08 +34: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:08 +35: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:08 +35: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:08 +36: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:08 +36: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:08 +37: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:08 +37: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 63203889eca761162cece955b8dbeaa753eacc6cfd9d942f399a560e43335122
- hash: 2a61733b9dcc367dba1b03d85c75f9f68872a94ca978b6139402bd956288da20

## Cycle: U4 (red)

- behavior: U4
- kind: red
- classification: assertionFailure
- evidence: U4 (FR-004, MessagingService.send) U4 — `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.
- subject-hash: 2874cc3793406d99e7806b7dcd8836c3c9a298603b30802a6ef1e96927df3959
- criterion: FR-004, MessagingService.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart --plain-name "`MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`."`
- exit: 1
- at: 2026-09-09T20:56:52.923306Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:05 +0: U4 ... transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.        
00:06 +0: U4 ... transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.        
00:06 +0 -1: U4 (FR-004, MessagingService.send) U4 — `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u4 (declared param 1: OutboundMessage)>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u4_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart -p vm --plain-name 'U4 (FR-004, MessagingService.send) U4 — `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.'

00:06 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: ddf1f35040dffb69f7709332435329f5bb8b3ae81f9621b4ca76f9bbc844404e

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T21:03:01.319956Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:06 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:06 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:06 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 3db2b963a6727db789aa1dd7400779dbcef95ea6e862d3775246b1d3806a8446
- hash: 77eebcb5e2fc4621a0b13981995b73ca334b63878587bb5775cf2cbfe141d277

## Cycle: A2 (error)

- behavior: A2
- kind: error
- outcome: subject-drift
- criterion: AC-2
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd make A2 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/001-messaging-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T21:06:49.681426Z
- output:
```
zfa tdd make: behavior A2
   feature: 001-messaging-port
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
zfa tdd make: behavior "A2" — the target test already passes, but the subject file at /Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a2_subject.dart no longer matches the shape the certified green evidence captured (issue #1036): a skip here would certify green on a subject the red evidence never exercised — the born-green placeholder class.
   certified green evidence subject-hash: a1a7189f5f8115fb690b0ee34f99ccdf74a450e25a5223b064771721e481fbf6
   current subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
--> fix: restore the subject to its certified shape (git checkout /Users/arrrrny/Developer/zuraffa_messaging/lib/tdd/001-messaging-port/a2_subject.dart), or — when the subject was hand-implemented and the passing test genuinely exercises it — re-certify the transition with `zfa tdd verify-red A2 --re-certify` (issue #1162), then re-run make.
make: behavior=A2 outcome=subject-drift feature=001-messaging-port
```

- schema: 1
- prev-hash: 7489d533291fc6ebb2397dd41bd70334fb380ab7802f5a6dd65f5a6baddf6161
- hash: b6e224eb647e18a4fe2acbd3284c7b5e9022b968e7edf1fe43e9ee3affcbdb45

## Cycle: A2 (green)

- behavior: A2
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T21:07:16.363128Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:05 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:05 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b6e224eb647e18a4fe2acbd3284c7b5e9022b968e7edf1fe43e9ee3affcbdb45
- hash: ecca3f8c739fe602ad1b1bee15c5b94a01ef7a4df80518b232617418d523847f

## Cycle: A3 (green)

- behavior: A3
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T21:07:27.808923Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:03 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:03 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 72784318c5c35b99773c69790aa684e2c3296cde0ccb35ce9b8b2298fd5a3de5
- hash: 089f33055c42a3a0e22ef3db77e00bc4e197d8d035ff859a0a4db060398217df

## Cycle: A4 (green)

- behavior: A4
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T21:07:37.874189Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:03 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:03 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 919f0540a2c7577b655a1fe58ef4c89b2339ad3be86438a7580042263cd2094c
- hash: bbabed3b0932f6e5fbb803ee90296570a1e0dbd7db760f9e13304fec35b8c789

## Cycle: A5 (green)

- behavior: A5
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T21:07:48.650763Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:03 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:03 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 91b37206ca988901df726ccc74e26d79ce38328ea3674746c32c78f9f6c95ce3
- hash: 7954573b079ec52f81ed0fea96e8035fcfb70b0cd695e9897d45a44f68ee2b62

## Cycle: A6 (green)

- behavior: A6
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T21:08:00.917918Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:04 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:04 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: a9662b74abc3b27a94a89f0d6c3ee85bdd6e7c41571e79d7c8c9ccfc599910b1
- hash: 163d09759021db5c781098a7d5e5f392e938adcbf1428227c53425da3a6fdb17

## Cycle: A7 (green)

- behavior: A7
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T21:08:12.491800Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:03 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:03 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 0da3276a412675b18043c4f2853192429c0522a19363d3693ada6b5b432abbed
- hash: fe44bdfca6a7a188cdc3001e415c62638bf98bc5c00f2e7e6e1e0a7efc142995

## Cycle: A8 (green)

- behavior: A8
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T21:08:20.466845Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:02 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:02 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b6755537a7bb58ef34680240ad04ca2b98ca99e63735b8bb17ea451b912cb3bf
- hash: b24efe3df375f2800b199e424a455533f32550d39416df28c58020d69ace0dfd

## Cycle: A9 (green)

- behavior: A9
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T21:08:28.013393Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 085636fb25316c8100615cbf3d30e6b47ca5b320b102be20c30194ab34430fd1
- hash: 674526f80973a48be96042542fbc34eb46c090dbab6e9a3cbad6d6cdfbd3c2e3

## Cycle: A10 (green)

- behavior: A10
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 0114b7358c34234d8ce002980b617a7d68bbf5c5197c32fd0e527fdd9e1f8368
- criterion: AC-10
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart --plain-name "every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based."`
- exit: 0
- at: 2026-09-09T21:08:37.011414Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a10_test.dart                                                                                                 
00:03 +0: A10 (AC-10) A10 — every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based.                                                                
00:03 +1: A10 (AC-10) A10 — every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based.                                                                
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4aabd40accf327ae212f6d3cca44048d97b04b96dc6d0783ffd49d00124696fa
- hash: c260b6038aca28751ef1ae8b6337038318b68ae6f0bcfbd55baabff5421a17ae

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T21:11:48.947270Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:04 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:04 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 77eebcb5e2fc4621a0b13981995b73ca334b63878587bb5775cf2cbfe141d277
- hash: 519ae0dad1a44ba750ea12726ec1ca87484101a105454a5cf96a215cf007fdf3

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T21:13:46.532747Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:02 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ecca3f8c739fe602ad1b1bee15c5b94a01ef7a4df80518b232617418d523847f
- hash: 75aaca157341a37919f006201469110e116005c266ac9b813791565f87ceb4d1

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T21:15:51.907945Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 089f33055c42a3a0e22ef3db77e00bc4e197d8d035ff859a0a4db060398217df
- hash: 2bc383cb50c97d33d5754c875ca9f93fe934c1b9cca016193dc781d022059bd5

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T21:18:28.440298Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:03 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:04 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:04 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: bbabed3b0932f6e5fbb803ee90296570a1e0dbd7db760f9e13304fec35b8c789
- hash: b306bca1a94c64b43da6b555d413be285beff3ac954af813cfc651ca6f4d0c34

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T21:20:32.818851Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7954573b079ec52f81ed0fea96e8035fcfb70b0cd695e9897d45a44f68ee2b62
- hash: 311e7d518fd4f57912e4847b012847022c65d71d7c9bbc3b9ba8682413e6d41b

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T21:22:38.887277Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 163d09759021db5c781098a7d5e5f392e938adcbf1428227c53425da3a6fdb17
- hash: 87bf1b08ac7be11abf60e1cd73cc78c6591592e901985d7f21558d16596d6f5d

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T21:24:35.229685Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:03 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:03 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: fe44bdfca6a7a188cdc3001e415c62638bf98bc5c00f2e7e6e1e0a7efc142995
- hash: ecf4171fd365e7a5677a1591ff431924fc8c16106fbee610e82d211c2a663842

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T21:26:39.282221Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:03 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:03 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b24efe3df375f2800b199e424a455533f32550d39416df28c58020d69ace0dfd
- hash: e76f646ddd17956e24ec44d67cab49295d2c60fc3e4ea041baa2ae5688b4d687

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T21:28:19.637751Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:03 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:03 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 674526f80973a48be96042542fbc34eb46c090dbab6e9a3cbad6d6cdfbd3c2e3
- hash: 283b65fb06d375617fa5740211e335d0549fbb5bec6cf3e790fc82880898e2c1

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: a4e074de923f6df2597f9b967f37e9451afd21de16504e1c1ed0ad2d1bf95bb0
- criterion: FR-004, MessagingService.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart --plain-name "`MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`."`
- exit: 0
- at: 2026-09-09T21:29:03.597947Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u4_test.dart                                                                                                  
00:02 +0: U4 ... transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.        
00:02 +1: U4 ... transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.        
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ddf1f35040dffb69f7709332435329f5bb8b3ae81f9621b4ca76f9bbc844404e
- hash: 432607417be4b80bf7076407690790ec5a561a0ba8c6ce427b6efe9b5a4ed6d8

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T21:31:24.134700Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +34: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:04 +34: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +35: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +35: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +36: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +36: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +37: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +37: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +38: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +38: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 2a61733b9dcc367dba1b03d85c75f9f68872a94ca978b6139402bd956288da20
- hash: 3c37caafcc8d335c1fafdca224b600f43f11e3a32b9a89bbb6a7aa0e915a4346

## Cycle: U5 (red)

- behavior: U5
- kind: red
- classification: assertionFailure
- evidence: U5 (FR-005, MessagingService.send, MessageTransport.send) U5 — Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.
- subject-hash: ce9d7d1354ab814ce8bda5dfa758d7c0b959f0d97c1f424e610bca8251128e0d
- criterion: FR-005, MessagingService.send, MessageTransport.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart --plain-name "Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history."`
- exit: 1
- at: 2026-09-09T21:32:59.483598Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart                                                                                                  
00:02 +0: U5 ... typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.  
00:02 +0 -1: U5 (FR-005, MessagingService.send, MessageTransport.send) U5 — Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u5 (declared param 1: OutboundMessage)>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u5_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart -p vm --plain-name 'U5 (FR-005, MessagingService.send, MessageTransport.send) U5 — Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 382373106857641e4a5b2c899f25615d7c2b7de85dd0a40a532e2fcf64c63a62

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T21:37:13.059668Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:03 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 519ae0dad1a44ba750ea12726ec1ca87484101a105454a5cf96a215cf007fdf3
- hash: 6cf205a9b5c9db5fe63a259f00c253dbfcca1d68b57d154f18b94947bede4e13

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T21:39:12.411317Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:02 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 75aaca157341a37919f006201469110e116005c266ac9b813791565f87ceb4d1
- hash: 27a749bb3ce17684e4c1ea5d69464a666cce550ae907f77f04d7887a76ab4714

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T21:41:21.474917Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 2bc383cb50c97d33d5754c875ca9f93fe934c1b9cca016193dc781d022059bd5
- hash: 49a9eabf8fe896884ab693d026a627dc2c96f918dcebf8e6b44d3bc5055bb837

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T21:43:03.823629Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:02 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b306bca1a94c64b43da6b555d413be285beff3ac954af813cfc651ca6f4d0c34
- hash: 98c342fa33b4a2db4cfda5be666c2e1c0257580318a493d614903595f6f91127

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T21:44:36.693822Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 311e7d518fd4f57912e4847b012847022c65d71d7c9bbc3b9ba8682413e6d41b
- hash: 1d5c948720112c3bd7b450a3d961d3be7f4db1fd78d066b096db512be5471857

## Cycle: A6 (error)

- behavior: A6
- kind: error
- outcome: runner-error
- criterion: AC-6
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd verify-red A6 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging`
- exit: 1
- at: 2026-09-09T21:45:43.114665Z
- output:
```
zfa tdd verify-red: behavior A6
   feature: 001-messaging-port
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 0
   classification: runner-error
zfa tdd verify-red: read-only integrity violation under test/ or lib/: lib/tdd/001-messaging-port/u5_subject.dart
   no evidence written
verify-red: behavior=A6 classification=runner-error certified=false feature=001-messaging-port
```

- schema: 1
- prev-hash: 87bf1b08ac7be11abf60e1cd73cc78c6591592e901985d7f21558d16596d6f5d
- hash: faf417ce78139ac9a3cb74a2a1e02e994dc6c380a7e96ab482038db6322872d2

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T21:47:22.751987Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:04 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:04 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6cf205a9b5c9db5fe63a259f00c253dbfcca1d68b57d154f18b94947bede4e13
- hash: 49287d25cd3a7cb7863178c1d273c1b565c670435cd5031cb015daaf9e47fe65

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T21:48:41.711697Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 27a749bb3ce17684e4c1ea5d69464a666cce550ae907f77f04d7887a76ab4714
- hash: b645b4bdb54014fc5a3ebc1bddf2a860faf191a2bd7c15370236b5d7e499c283

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T21:50:10.266930Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 49a9eabf8fe896884ab693d026a627dc2c96f918dcebf8e6b44d3bc5055bb837
- hash: 25f774848f703bc6c3be3cfa4b103ad22327e5091532220bce8d43ecebc4b17c

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T21:51:34.079871Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 98c342fa33b4a2db4cfda5be666c2e1c0257580318a493d614903595f6f91127
- hash: c513bc75cfe11e5165155ae47e359033d94872f84613ed529f7783a383a06c8f

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T21:53:05.452432Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1d5c948720112c3bd7b450a3d961d3be7f4db1fd78d066b096db512be5471857
- hash: c8e9f8dcc94e1dc70395585c5405d3eee18d42918527a0e92e2f6ce49e16ea93

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T21:54:32.220060Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: faf417ce78139ac9a3cb74a2a1e02e994dc6c380a7e96ab482038db6322872d2
- hash: 7aba26a09ad80e5023b860eba3dd5e43130a45cb2734a445b2f137a687b5cdfa

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T21:55:45.276273Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ecf4171fd365e7a5677a1591ff431924fc8c16106fbee610e82d211c2a663842
- hash: 0877f16562039c3c9dcce20ceb04f30f610b0ef0aa5cacddc8c70505f5dc70da

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T21:57:00.579883Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e76f646ddd17956e24ec44d67cab49295d2c60fc3e4ea041baa2ae5688b4d687
- hash: 1a32f9cf8b941020c1ff3dfdfadcf969e3493c43578fe35fa4a083b500970b45

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T21:58:06.119360Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:01 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 283b65fb06d375617fa5740211e335d0549fbb5bec6cf3e790fc82880898e2c1
- hash: 17287122475c578d73bf56c091dc5e357ca40e66d647de61aebfb30c961e5a07

## Cycle: U5 (error)

- behavior: U5
- kind: error
- outcome: generation-error
- criterion: FR-005, MessagingService.send, MessageTransport.send
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd make U5 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/001-messaging-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T21:59:20.866239Z
- output:
```
zfa tdd make: behavior U5
   feature: 001-messaging-port
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart
   suite baseline: cached (2026-09-09T19:13:22.280269Z) — 8 pre-existing failure(s) (issue #741)
   plan: 2 step(s)
   terminal build step failed with 2 analyzer error(s) — a non-compiling generated tree is not tolerable noise (issue #942): the per-behavior guard refuses the tolerance.
zfa tdd make: generation step failed at index 1 (build generated code for behavior U5):
   command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
   exit: 1
   output (tail):
ing lib...

  error - tdd/001-messaging-port/u5_subject.dart:54:7 - Missing concrete implementation of 'MessageTransport.acknowledge'. Try implementing the missing method, or make the class abstract. - non_abstract_class_inherits_abstract_member
  error - tdd/001-messaging-port/u5_subject.dart:92:1 - Expected a method, getter, setter or operator declaration. This appears to be incomplete code. Try removing it or completing it. - expected_executable
warning - tdd/001-messaging-port/u5_subject.dart:90:4 - The annotation 'override' can only be used on fields, getters, methods, or setters. - invalid_annotation_target

3 issues found.

❌ dart analyze reported 2 error(s) and 1 warning(s) — generated code does not compile cleanly.
   Fix the generator or run with --no-analyze to skip this check.

make: behavior=U5 outcome=generation-error feature=001-messaging-port
```

- schema: 1
- prev-hash: 382373106857641e4a5b2c899f25615d7c2b7de85dd0a40a532e2fcf64c63a62
- hash: 6c90820da11082c5856dc1509c89208908deb759e8014beb42646aa84b41b6b7

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T22:01:37.654639Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 49287d25cd3a7cb7863178c1d273c1b565c670435cd5031cb015daaf9e47fe65
- hash: 79fd8b1d21149940705e3d06b18f97cc289285a33cebb0a37308788b67c4fee2

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T22:02:48.059105Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b645b4bdb54014fc5a3ebc1bddf2a860faf191a2bd7c15370236b5d7e499c283
- hash: 12442cb763a2e29389cb13183bb5c2a0715eb664ed93c830ed8b76a627f1c3aa

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T22:03:56.083292Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:01 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 25f774848f703bc6c3be3cfa4b103ad22327e5091532220bce8d43ecebc4b17c
- hash: 5d07a7df04373c19d2ae9901b9ee248f69c1883b320bd7a1ac766ffabb64c046

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T22:05:19.070544Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c513bc75cfe11e5165155ae47e359033d94872f84613ed529f7783a383a06c8f
- hash: 0a00b91182f387ecffea0b7637427a21aeda176864ed8cf447dbba4c07b9a3eb

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T22:06:32.729119Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:01 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c8e9f8dcc94e1dc70395585c5405d3eee18d42918527a0e92e2f6ce49e16ea93
- hash: 515f43059f7da9ffd46c8f6807e4a29fb5a320c5fa34e9d0bc977e9dca33019c

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T22:07:51.999467Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7aba26a09ad80e5023b860eba3dd5e43130a45cb2734a445b2f137a687b5cdfa
- hash: 7c5077cfe57442efcd955132f6529bafdb5ce2ec190b7d1ef760a1a95d282d01

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T22:09:01.178909Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 0877f16562039c3c9dcce20ceb04f30f610b0ef0aa5cacddc8c70505f5dc70da
- hash: e5a5c8937cf235f837a0e7058536000620da8bcc49a17acffe335c232701ef70

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T22:10:11.881135Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1a32f9cf8b941020c1ff3dfdfadcf969e3493c43578fe35fa4a083b500970b45
- hash: 6d0af866a30f4317abd7df4ae6ba8d8f5f30d3ae9b1a77ff8ffcd1dc033c568e

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T22:11:21.048162Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:01 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 17287122475c578d73bf56c091dc5e357ca40e66d647de61aebfb30c961e5a07
- hash: 617c2ddf5a2b09a6e468b1b0b8c42d84a2a443716c3375dd72be993e637b35e3

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 3ee0c25909b6b9f63276a1cb941c972cfc342bd6641140d602b0f222d71d9d67
- criterion: FR-005, MessagingService.send, MessageTransport.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart --plain-name "Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history."`
- exit: 0
- at: 2026-09-09T22:11:49.489933Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u5_test.dart                                                                                                  
00:02 +0: U5 ... typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.  
00:02 +1: U5 ... typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6c90820da11082c5856dc1509c89208908deb759e8014beb42646aa84b41b6b7
- hash: 6be7050def063cde933a5c9d3e63cac0a4ed122b793ddb1d51f64b86eed851c0

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test "test/tdd/001-messaging-port/u5_test.dart"`
- exit: 0
- at: 2026-09-09T22:12:52.969858Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
00:00 +0: loading test/tdd/001-messaging-port/u5_test.dart                                                                                                                                             
00:01 +0: loading test/tdd/001-messaging-port/u5_test.dart                                                                                                                                             
00:01 +0: U5 ... typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.  
00:01 +1: U5 ... typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.  
00:01 +1: All tests passed!
re-proof: scoped (1 covering test(s) for 1 changed file(s); spec 069 T001 — the full gate runs at feature completion + nightly)
receipts refreshed: 1 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/tdd/001-messaging-port/u5_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: 3c37caafcc8d335c1fafdca224b600f43f11e3a32b9a89bbb6a7aa0e915a4346
- hash: 7ba2548ce5792dd6dcff26c77a65a7b0f63bc48a72d6f8045182d404f8868cb7

## Cycle: U6 (red)

- behavior: U6
- kind: red
- classification: assertionFailure
- evidence: U6 (FR-006, MessagingService.send) U6 — `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.
- subject-hash: 1ea5540af367162c117853f03fea27f9d0ca66d9f5a8fe5c6a6b448733a61332
- criterion: FR-006, MessagingService.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart --plain-name "`MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations."`
- exit: 1
- at: 2026-09-09T22:13:35.375192Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart                                                                                                  
00:01 +0: U6 ... MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.          
00:01 +0 -1: U6 (FR-006, MessagingService.send) U6 — `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u6 (declared param 1: OutboundMessage)>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u6_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart -p vm --plain-name 'U6 (FR-006, MessagingService.send) U6 — `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: f1609711f501b502902e9a7ce26c65f0fbda8eee9846f63a8696f6932b62b56c

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T22:16:40.089708Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 79fd8b1d21149940705e3d06b18f97cc289285a33cebb0a37308788b67c4fee2
- hash: dbf23aa7412323d1fe3f4e6471040091cbeda29e57a5a299c3d2b2144a134f19

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T22:18:00.446456Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 12442cb763a2e29389cb13183bb5c2a0715eb664ed93c830ed8b76a627f1c3aa
- hash: 5303f5fedf198464e36cc0af75e4ab3bf94c6c4d008cb193ed41b1a1b1048e8e

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T22:19:08.206657Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 5d07a7df04373c19d2ae9901b9ee248f69c1883b320bd7a1ac766ffabb64c046
- hash: 1b8f769b1f247277dfded7961e384f9d1d1ba4642e35c090284e54e7342af8a0

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T22:20:19.848613Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 0a00b91182f387ecffea0b7637427a21aeda176864ed8cf447dbba4c07b9a3eb
- hash: 6ef24dea72538e6e2d941dd471e0c0c1b3a5224e8c1d723043fe966b704f4d53

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T22:21:34.280865Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:01 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 515f43059f7da9ffd46c8f6807e4a29fb5a320c5fa34e9d0bc977e9dca33019c
- hash: e2b1e01b8a983ae459811c2b7885166df5cb8194a98855a4c82a1aab56220e48

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T22:22:48.677022Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7c5077cfe57442efcd955132f6529bafdb5ce2ec190b7d1ef760a1a95d282d01
- hash: c40a930c0a48ce5014070a95082432faf19157547306c531427d31fc694da2b8

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T22:24:02.206726Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e5a5c8937cf235f837a0e7058536000620da8bcc49a17acffe335c232701ef70
- hash: 4278f4aa65aff42f288dac73fad509c7eb162bd07da1747b94d16fc3b30180a0

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T22:25:17.609640Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6d0af866a30f4317abd7df4ae6ba8d8f5f30d3ae9b1a77ff8ffcd1dc033c568e
- hash: 5fd3cdb1bf4ab90b3d377f6f16edafc10251e25e5338c886942b52ed84b3aced

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T22:26:37.000436Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 617c2ddf5a2b09a6e468b1b0b8c42d84a2a443716c3375dd72be993e637b35e3
- hash: 96a2e7aa7f79212735fd5c6b4fe0a1358a79bafda2bcf7602e05b3b8338b9e86

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: be2b7492c7d633d4946349ec9827a219d8bfb1d400dadffe5121612140304577
- criterion: FR-006, MessagingService.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart --plain-name "`MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations."`
- exit: 0
- at: 2026-09-09T22:27:12.301755Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u6_test.dart                                                                                                  
00:04 +0: U6 ... MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.          
00:04 +1: U6 ... MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.          
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f1609711f501b502902e9a7ce26c65f0fbda8eee9846f63a8696f6932b62b56c
- hash: 310bd75cd7266ef45f4cdbe8b7b54a6c2056383f23c149e38d5e624646355d58

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test "test/tdd/001-messaging-port/u6_test.dart"`
- exit: 0
- at: 2026-09-09T22:28:45.869066Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
00:00 +0: loading test/tdd/001-messaging-port/u6_test.dart                                                                                                                                             
00:01 +0: loading test/tdd/001-messaging-port/u6_test.dart                                                                                                                                             
00:02 +0: loading test/tdd/001-messaging-port/u6_test.dart                                                                                                                                             
00:02 +0: U6 ... MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.          
00:02 +1: U6 ... MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.          
00:02 +1: All tests passed!
re-proof: scoped (1 covering test(s) for 1 changed file(s); spec 069 T001 — the full gate runs at feature completion + nightly)
receipts refreshed: 1 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/tdd/001-messaging-port/u6_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: 7ba2548ce5792dd6dcff26c77a65a7b0f63bc48a72d6f8045182d404f8868cb7
- hash: 7343245db22e3bf5062878900ab8139ac4d08eb1bf7b60a24475a2afaa267f0a

## Cycle: U7 (red)

- behavior: U7
- kind: red
- classification: assertionFailure
- evidence: U7 (FR-007, MessagingService.markRead) U7 — `MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id.
- subject-hash: 94ab8e65918820fc71d6134e9389c8c6d1e7826423453fc83b1e8360a9adf85c
- criterion: FR-007, MessagingService.markRead
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart --plain-name "`MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id."`
- exit: 1
- at: 2026-09-09T22:29:43.163931Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart                                                                                                  
00:02 +0: U7 ... that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id.  
00:02 +0 -1: U7 (FR-007, MessagingService.markRead) U7 — `MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id. [E]
  Expected: <Instance of 'bool'>
    Actual: UnimplementedError:<UnimplementedError: subject_u7 not implemented: markRead(String) -> bool>
     Which: is not an instance of 'bool'
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u7_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart -p vm --plain-name 'U7 (FR-007, MessagingService.markRead) U7 — `MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor'\''s ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id.'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 7a3bb8485650b120be0201dc8f6e9868bba3a99d2782043d96b335ddec1b9eea

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: 80e60f6446bb327b1aff6d9af68a17931f7a810894379ea5315b9d6bf8bf6334
- criterion: FR-007, MessagingService.markRead
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart --plain-name "`MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id."`
- exit: 0
- at: 2026-09-09T22:32:09.339031Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u7_test.dart                                                                                                  
00:00 +0: U7 ... that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id.  
00:00 +1: U7 ... that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id.  
00:00 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd func U7 --feature 001-messaging-port
    exit: 0
    purpose: scaffold the return function for behavior U7 from its description
  - step: /Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build
    exit: 0
    purpose: build generated code for behavior U7
- suite: baseline=8 guard=0 new=(none)

- schema: 1
- prev-hash: 7a3bb8485650b120be0201dc8f6e9868bba3a99d2782043d96b335ddec1b9eea
- hash: 9d42bfaf995b2778f9624a83ee022a3653dfbd9b85aba8dbae41e8cc0f4bc5a9

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T22:34:08.859594Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +37: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:06 +37: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:06 +38: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:06 +38: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:06 +39: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:06 +39: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:06 +40: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:06 +40: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:06 +41: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:06 +41: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 7343245db22e3bf5062878900ab8139ac4d08eb1bf7b60a24475a2afaa267f0a
- hash: 0751915f25d2f39cd79f1946bf0e9991c040118dad1010f5e6737d98082961d8

## Cycle: U8 (error)

- behavior: U8
- kind: error
- outcome: compile-error
- criterion: FR-008, MessagingService.register
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd verify-red U8 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging`
- exit: 1
- at: 2026-09-09T22:35:08.907Z
- output:
```
zfa tdd verify-red: behavior U8
   feature: 001-messaging-port
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U8 classification=compile-error certified=false feature=001-messaging-port

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: genesis
- hash: aaa4cbcdd43219fd9d5b7f124113903443b86cef4c968f7510dd42d3bd85580b

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T22:39:00.402458Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: dbf23aa7412323d1fe3f4e6471040091cbeda29e57a5a299c3d2b2144a134f19
- hash: dcda372626c1acad1d44a34d600b63e1d941e7991d9e0692dd3604fbfe16965b

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T22:40:23.197439Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 5303f5fedf198464e36cc0af75e4ab3bf94c6c4d008cb193ed41b1a1b1048e8e
- hash: 8090b215c57fbebad6ed97408968b88c2f5bc165f32a60ecc58473c5855acf06

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T22:41:47.692686Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1b8f769b1f247277dfded7961e384f9d1d1ba4642e35c090284e54e7342af8a0
- hash: 143ffa6a88abc66f79ae59b62379a1fba049e69f7cdca177262bc801223f8438

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T22:43:10.430102Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:02 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6ef24dea72538e6e2d941dd471e0c0c1b3a5224e8c1d723043fe966b704f4d53
- hash: 0a219d53b0ea1d0738334d4bc173b7389b59133e2e74f5f091bd8f0a80c504ef

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T22:44:44.087499Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e2b1e01b8a983ae459811c2b7885166df5cb8194a98855a4c82a1aab56220e48
- hash: dca68b9e9a33cc4c66fe23141e832f0e892a002e401820001254337280ec2d3a

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T22:46:36.206644Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:02 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c40a930c0a48ce5014070a95082432faf19157547306c531427d31fc694da2b8
- hash: 5640ad8263094765a0d377fa1e887b36dafc18d97075f4ec5535004ece68d41b

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T22:48:10.860001Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:02 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:02 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4278f4aa65aff42f288dac73fad509c7eb162bd07da1747b94d16fc3b30180a0
- hash: 8d29b5cabeb9c65afa01ffff4412f54b2f3e5f557c0de8da81f6c498272190ff

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T22:49:53.242909Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:05 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:05 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 5fd3cdb1bf4ab90b3d377f6f16edafc10251e25e5338c886942b52ed84b3aced
- hash: 8c1fbfe1eea27901f405b684f1eba1cd1cd542cd4eddbe92a87edc1efaf9b76a

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T22:51:41.601636Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 96a2e7aa7f79212735fd5c6b4fe0a1358a79bafda2bcf7602e05b3b8338b9e86
- hash: fdd73eeb942595f8cae211dbe1f198a9f046d03479bf2a9db7c7b6132c8f5cc2

## Cycle: U8 (error)

- behavior: U8
- kind: error
- outcome: not-certified-red
- criterion: FR-008, MessagingService.register
- test: test/
- command: `dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart tdd make U8 --feature 001-messaging-port --project /Users/arrrrny/Developer/zuraffa_messaging --suite-baseline /Users/arrrrny/Developer/zuraffa_messaging/specs/001-messaging-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T22:53:04.239351Z
- output:
```
zfa tdd make: behavior U8
   feature: 001-messaging-port
   test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart
zfa tdd make: behavior "U8" has no certified-red evidence in cycle-log.md. Run `zfa tdd verify-red U8` first.
make: behavior=U8 outcome=not-certified-red feature=001-messaging-port
```

- schema: 1
- prev-hash: aaa4cbcdd43219fd9d5b7f124113903443b86cef4c968f7510dd42d3bd85580b
- hash: 1c3a206b0d016febb6fe8c23d7774f0b9059da7a9c9ad7aaeaf2a7f2f38d84c6

## Cycle: U8 (red)

- behavior: U8
- kind: red
- classification: assertionFailure
- evidence: U8 (FR-008, MessagingService.register) U8 — The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.
- subject-hash: e98b309c33de319e4d6e8a9cea1600a7c6cb208a3c34b67594cea6ab74ab830b
- criterion: FR-008, MessagingService.register
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart --plain-name "The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance."`
- exit: 1
- at: 2026-09-09T22:54:29.814464Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart                                                                                                  
00:01 +0: U8 ... The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.
00:01 +0 -1: U8 (FR-008, MessagingService.register) U8 — The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u8 not implemented>
  the composition root must be implemented
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u8_test.dart 34:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart -p vm --plain-name 'U8 (FR-008, MessagingService.register) U8 — The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 1c3a206b0d016febb6fe8c23d7774f0b9059da7a9c9ad7aaeaf2a7f2f38d84c6
- hash: 6ca1191136cec58e20021de48892c51beeb4f7a498b8cc65b8d828b125785bf3

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T22:55:59.468582Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: dcda372626c1acad1d44a34d600b63e1d941e7991d9e0692dd3604fbfe16965b
- hash: f1a81a956adbc016a73566fd697a1d467383ee69a20b8986b2c734c2cb092578

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T22:57:38.333244Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:02 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 8090b215c57fbebad6ed97408968b88c2f5bc165f32a60ecc58473c5855acf06
- hash: 09ad870ba78798e4d00bb60df2fcac5afb5c0c74c68d211f4017a9c02edcdb90

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T22:58:53.414924Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:01 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 143ffa6a88abc66f79ae59b62379a1fba049e69f7cdca177262bc801223f8438
- hash: f21ff0420ed836ae08e1870b0ff0cf84553d7517277c8f4e92e7069a40988fc2

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T23:00:09.478093Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:02 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:02 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 0a219d53b0ea1d0738334d4bc173b7389b59133e2e74f5f091bd8f0a80c504ef
- hash: e095e39c9ccbe98cf00a5090b2be696528f4e2950382521d6a2f8363b10edf90

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T23:01:42.698760Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:03 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:03 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: dca68b9e9a33cc4c66fe23141e832f0e892a002e401820001254337280ec2d3a
- hash: 671b83812bf9e9ec82d728774c3c19b817bd0acce15572ebba1c6735c0fd0faa

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T23:03:04.716565Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:01 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 5640ad8263094765a0d377fa1e887b36dafc18d97075f4ec5535004ece68d41b
- hash: fc5d1379317602eb3e91cf8052c71bb29971783613c0e002a3a37802635e2e88

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T23:04:20.624229Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 8d29b5cabeb9c65afa01ffff4412f54b2f3e5f557c0de8da81f6c498272190ff
- hash: 1ef3be4495168afd3424dff8f6286dee12b8f74a0c6fb83e1fbca35ba93c4128

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T23:05:36.766707Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 8c1fbfe1eea27901f405b684f1eba1cd1cd542cd4eddbe92a87edc1efaf9b76a
- hash: dfa24bd5e678ee41fd9b89cf224192eb81eb2cf6a239ad038e8b55be555e3370

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T23:07:06.122983Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: fdd73eeb942595f8cae211dbe1f198a9f046d03479bf2a9db7c7b6132c8f5cc2
- hash: 9bc897c6f573ddd7bcb30ae26b8d88d02d166cf296b2ec59f958550d5eff17af

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 5d3e403ee0cf75b6830c4e2be41bb310a3d6615a435f5c5d15b6e788c2e12de7
- criterion: FR-008, MessagingService.register
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart --plain-name "The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance."`
- exit: 0
- at: 2026-09-09T23:07:31.928014Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u8_test.dart                                                                                                  
00:02 +0: U8 ... The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.
00:02 +1: U8 ... The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6ca1191136cec58e20021de48892c51beeb4f7a498b8cc65b8d828b125785bf3
- hash: f2208dd298359a36aca227dd7977381bcab38398c2e52456d22179cf46f6f59e

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:08:54.620820Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +38: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:05 +38: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +39: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +40: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +41: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +42: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 0751915f25d2f39cd79f1946bf0e9991c040118dad1010f5e6737d98082961d8
- hash: e91c44af127becf5e3d9f3c56be2a5e7933ee3814e7f03a07cf3dc72f71e5a65

## Cycle: U9 (red)

- behavior: U9
- kind: red
- classification: assertionFailure
- evidence: U9 (FR-009, Message) U9 — Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.
- subject-hash: 9e07fce5497615faf3866493db87ec554605fd18fce97aa47eeead8e9393e979
- criterion: FR-009, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart --plain-name "Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based."`
- exit: 1
- at: 2026-09-09T23:09:48.034764Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart                                                                                                  
00:01 +0: U9 ... `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.  
00:01 +0 -1: U9 (FR-009, Message) U9 — Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based. [E]
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u9 not implemented>
  
  package:matcher                                expect
  test/tdd/001-messaging-port/u9_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart -p vm --plain-name 'U9 (FR-009, Message) U9 — Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.'

00:01 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: ebcd689645f0275a1d2d3a5a545cfd5ddc17d940a17c052d70bdd01f0cf9192d

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 5036f146b5480ab12dd635dd3b1106ec921926988a26d81da9bd41ab6c51bce8
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart --plain-name "each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history."`
- exit: 0
- at: 2026-09-09T23:12:40.000326Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a1_test.dart                                                                                                  
00:02 +0: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: A1 ... ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f1a81a956adbc016a73566fd697a1d467383ee69a20b8986b2c734c2cb092578
- hash: f7fbc0b5703d0bf90ab94cf44883ad1567f1949754399680c1fa6bdc4a4d16f0

## Cycle: A2 (green)

- behavior: A2
- kind: green
- subject-hash: 0734039386d64be40a040a8fa71bad5ce7e0baf3ea699a331385b7a7af92e5cf
- criterion: AC-2
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart --plain-name "the typed `MessagingException` with code `no_transport` is thrown."`
- exit: 0
- at: 2026-09-09T23:14:00.442409Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a2_test.dart                                                                                                  
00:02 +0: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:02 +1: A2 (AC-2) A2 — the typed `MessagingException` with code `no_transport` is thrown.                                                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 09ad870ba78798e4d00bb60df2fcac5afb5c0c74c68d211f4017a9c02edcdb90
- hash: 2cd86b71292ea571aff12e4c6d7b68cbde7fa141117cf2538d5749a18981c70b

## Cycle: A3 (green)

- behavior: A3
- kind: green
- subject-hash: 911d90da9c9aff85162b43acd51eb286ea3a707b382eeaee1f3f830370ac1d14
- criterion: AC-3
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart --plain-name "the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history."`
- exit: 0
- at: 2026-09-09T23:15:46.625188Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a3_test.dart                                                                                                  
00:02 +0: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: A3 (AC-3) A3 — the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.               
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f21ff0420ed836ae08e1870b0ff0cf84553d7517277c8f4e92e7069a40988fc2
- hash: 08174f3e69758a0ac43c8f684ea29cc67ca3a3f0dad505e41b85c60ac44e6b69

## Cycle: A4 (green)

- behavior: A4
- kind: green
- subject-hash: e1e6068401ce6e31bb7a4856f6b34093a60931c194a0c1a25052cc2dabc6f5e8
- criterion: AC-4
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart --plain-name "the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true."`
- exit: 0
- at: 2026-09-09T23:17:04.173582Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a4_test.dart                                                                                                  
00:01 +0: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: A4 (AC-4) A4 — the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e095e39c9ccbe98cf00a5090b2be696528f4e2950382521d6a2f8363b10edf90
- hash: 2fc613a5253ab3e51cc2ad4ba3e0f01582f8190e1e1f0e13708de47d9d3e8800

## Cycle: A5 (green)

- behavior: A5
- kind: green
- subject-hash: 8a8f5fbb6bf1d440750bcf62163c22bc656fdc9df439d4ed2a79be1eb3d9a140
- criterion: AC-5
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart --plain-name "it completes false without touching any transport."`
- exit: 0
- at: 2026-09-09T23:18:23.843061Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a5_test.dart                                                                                                  
00:02 +0: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: A5 (AC-5) A5 — it completes false without touching any transport.                                                                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 671b83812bf9e9ec82d728774c3c19b817bd0acce15572ebba1c6735c0fd0faa
- hash: afc6c22a520105e02b933b3e11add5ec9a15b7863203e2a250fdfc72d46f0a06

## Cycle: A6 (green)

- behavior: A6
- kind: green
- subject-hash: eb8f8b8fcff5fd8c7f8b0d4455c32bfe959d15f1ac15023f099f42e8ac1aaf0f
- criterion: AC-6
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart --plain-name "the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations."`
- exit: 0
- at: 2026-09-09T23:19:40.927173Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a6_test.dart                                                                                                  
00:01 +0: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:01 +1: A6 (AC-6) A6 — the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.                                                                 
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: fc5d1379317602eb3e91cf8052c71bb29971783613c0e002a3a37802635e2e88
- hash: efc7688dd92a2f5ba19f304b740344c458f529d8fdda1c9036beb9f9ea20d83b

## Cycle: A7 (green)

- behavior: A7
- kind: green
- subject-hash: 636eb20961daf5d38f975d9fdc515b8e8c1abfc517832f4b0b99e32268da5955
- criterion: AC-7
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart --plain-name "only the later transport receives the send, and the `channels` snapshot remains a single stable key."`
- exit: 0
- at: 2026-09-09T23:21:17.978737Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a7_test.dart                                                                                                  
00:02 +0: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:02 +1: A7 (AC-7) A7 — only the later transport receives the send, and the `channels` snapshot remains a single stable key.                                                                          
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1ef3be4495168afd3424dff8f6286dee12b8f74a0c6fb83e1fbca35ba93c4128
- hash: 91a9caf8bb4ff66911e50646b24ad4205d9ff1056b159230ce5492df97063ea4

## Cycle: A8 (green)

- behavior: A8
- kind: green
- subject-hash: e0a8782c075a6a6090d221f51221278a40b8ce14e7043ba7d9f7507e5b5d19ea
- criterion: AC-8
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart --plain-name "both resolutions yield the identical instance."`
- exit: 0
- at: 2026-09-09T23:22:36.794351Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a8_test.dart                                                                                                  
00:01 +0: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: A8 (AC-8) A8 — both resolutions yield the identical instance.                                                                                                                                
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: dfa24bd5e678ee41fd9b89cf224192eb81eb2cf6a239ad038e8b55be555e3370
- hash: 4793412aab2c29d82b46f304611583bd3c4eafc6960d343d8975273ec21cd6e9

## Cycle: A9 (green)

- behavior: A9
- kind: green
- subject-hash: ddad9cae6b384f9ec21cc791e22e695c786b8fbef338d9f40379bc22a550d07f
- criterion: AC-9
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart --plain-name "exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist."`
- exit: 0
- at: 2026-09-09T23:23:50.858646Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/a9_test.dart                                                                                                  
00:02 +0: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: A9 (AC-9) A9 — exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 9bc897c6f573ddd7bcb30ae26b8d88d02d166cf296b2ec59f958550d5eff17af
- hash: ec764fbae31ae3779d91789c4488d8810291cbca7a22cc0f90da2022913f8035

## Cycle: U9 (green)

- behavior: U9
- kind: green
- subject-hash: a3bd60023ebbe6d304351fe8c188a4e83e104719fcedc2606d7e9de66db0e85a
- criterion: FR-009, Message
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart --plain-name "Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based."`
- exit: 0
- at: 2026-09-09T23:24:16.417838Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u9_test.dart                                                                                                  
00:01 +0: U9 ... `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.  
00:01 +1: U9 ... `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.  
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ebcd689645f0275a1d2d3a5a545cfd5ddc17d940a17c052d70bdd01f0cf9192d
- hash: d01594eee56b4033ba0344baad42cd898407d02d7ffb9a4f4f7f8f35abb3b083

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test "test/tdd/001-messaging-port/u9_test.dart"`
- exit: 0
- at: 2026-09-09T23:25:46.542004Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
00:00 +0: loading test/tdd/001-messaging-port/u9_test.dart                                                                                                                                             
00:01 +0: loading test/tdd/001-messaging-port/u9_test.dart                                                                                                                                             
00:02 +0: loading test/tdd/001-messaging-port/u9_test.dart                                                                                                                                             
00:02 +0: U9 ... `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.  
00:02 +1: U9 ... `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.  
00:02 +1: All tests passed!
re-proof: scoped (1 covering test(s) for 1 changed file(s); spec 069 T001 — the full gate runs at feature completion + nightly)
receipts refreshed: 1 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/dart-sdk/bin/dart /Users/arrrrny/Developer/zuraffa_messaging/.zfa-freeze/zuraffa/bin/zfa.dart build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/tdd/001-messaging-port/u9_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: e91c44af127becf5e3d9f3c56be2a5e7933ee3814e7f03a07cf3dc72f71e5a65
- hash: 04f1e809b043b3c624ea18599128c7450adb4ad1f2536c1bc137aea77eaebccd

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:27:12.331256Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:04 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 04f1e809b043b3c624ea18599128c7450adb4ad1f2536c1bc137aea77eaebccd
- hash: df4e2b3aaa66c6cbcd2e4392c357a29ccc78481d97d6503394150fe338524576

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:28:18.387319Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:04 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: df4e2b3aaa66c6cbcd2e4392c357a29ccc78481d97d6503394150fe338524576
- hash: 654e291e3358473d6c97155ae3ff4a9a41d5b9b580b960c41157708332cdbac5

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:29:23.496385Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:04 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 654e291e3358473d6c97155ae3ff4a9a41d5b9b580b960c41157708332cdbac5
- hash: 8797e85c5d751089a34564615c968eeb8426273335565a763f69a807b91b2ddb

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:30:39.054301Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:05 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 8797e85c5d751089a34564615c968eeb8426273335565a763f69a807b91b2ddb
- hash: d7f9aff6f0cd1df1e6ccccb7d64e0125ef88165c2ba0da061fa0fb483a4de92f

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:31:54.704008Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:05 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: d7f9aff6f0cd1df1e6ccccb7d64e0125ef88165c2ba0da061fa0fb483a4de92f
- hash: 4d251d7f0e3e3929b0fdb96266031a5f0970ef6c7fc5e1035a4344b54a58212f

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:33:11.776533Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:04 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 4d251d7f0e3e3929b0fdb96266031a5f0970ef6c7fc5e1035a4344b54a58212f
- hash: a7fa50fc632d6e403f84f98de88d8eb8f8f88b43fb9b8700dfb9eeda63ceb993

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:34:29.003458Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:05 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: a7fa50fc632d6e403f84f98de88d8eb8f8f88b43fb9b8700dfb9eeda63ceb993
- hash: 6a097624aeab5a0ccf9f4c30e53f0aaae54ab700d2170050d722159fe8b6e3c9

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:35:43.840125Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:04 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 6a097624aeab5a0ccf9f4c30e53f0aaae54ab700d2170050d722159fe8b6e3c9
- hash: 40da65e3eca21dea7c1a6bf5273fcfd890260308f680ba4621ef6f8fb7155a7c

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:37:21.809057Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:08 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:08 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:08 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:08 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:08 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:08 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:08 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:08 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:08 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:08 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 40da65e3eca21dea7c1a6bf5273fcfd890260308f680ba4621ef6f8fb7155a7c
- hash: 9e8e148ff5b5e5c61f1f8551535286fe902f7635b20732b02829d7c34c8e866a

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:38:33.444793Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:04 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:04 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:04 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:04 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:04 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 9e8e148ff5b5e5c61f1f8551535286fe902f7635b20732b02829d7c34c8e866a
- hash: b360fa5e52077bbbe22954b6fb599a4ee8f2d10446ea610f1e71d74d378c62a2

## Cycle: 001-messaging-port-refactor (refactor)

- behavior: 001-messaging-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T23:39:41.397210Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +39: test/messaging_test.dart: MessagingService — channel routing sending on an unregistered channel is a typed error                                                                            
00:05 +39: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: MessagingService — channel routing a later registration for the same channel replaces the first                                                                   
00:05 +40: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts history lists every sent message in order                                                                                                      
00:05 +41: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: history + receipts markRead routes to the sending transport; unknown ids are false                                                                                
00:05 +42: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: test/messaging_test.dart: registerMessagingDependencies wires the service onto GetIt                                                                                                        
00:05 +43: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: b360fa5e52077bbbe22954b6fb599a4ee8f2d10446ea610f1e71d74d378c62a2
- hash: 7a37b78827a6b437c34ed26b2a91465f0b6eb8d5684a09e5d10cd54d74b0a6e9

## Two-cycle run: 001-messaging-port

- feature: 001-messaging-port
- engine-receipt: 04-engine-receipt.json (verdict: green)
- skin-receipt: 04-skin-receipt.json (verdict: green)
- at: 2026-09-09T23:39:41.629461Z

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 2ff37813bc95a42b5bb469228d130cc489b1e73de898c573bb37890541aa6c10
- criterion: FR-001, MessageTransport.send
- test: /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart --plain-name "`OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body."`
- exit: 0
- at: 2026-09-09T23:42:56.659727Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_messaging/test/tdd/001-messaging-port/u1_test.dart                                                                                                  
00:01 +0: U1 ... MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. 
00:01 +1: U1 ... MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. 
00:01 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: bad2c2bf4d50200fcd4ff6929bb7e3df3fe57b327421799f4b72ca425f326f92
- hash: 79fb1214fce2637470c1f339330705bed0e384435239e99ffe520fadebc6f5a7

