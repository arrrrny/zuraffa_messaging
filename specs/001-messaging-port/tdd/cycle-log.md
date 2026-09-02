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
