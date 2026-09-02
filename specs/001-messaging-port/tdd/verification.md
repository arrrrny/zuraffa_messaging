---
feature: 001-messaging-port
verdict: PASS
standard: .specify/extensions/tdd/templates/tdd-test-quality-rubric.md # rubric graded against (toolchain-level)
verified_at: 2ce3bc1 # short SHA audited (the feature's TDD commit)
behaviors: 14
proven: 14
likely: 0
test_after: 0
no_test: 0
not_applicable: 0
high_smells: 0
criteria_total: 9
criteria_covered: 9
mutation_score: 100 # scope: lib/src/messaging_service.dart, lib/src/data/transport/in_memory_transport.dart, message_transport.dart, the delivery-state enum, and the generated Message serializers; deliberate-mutant sweep (14/14 killed) — see tooling note
mutants_survived: 0
suite: 24 passed, 0 failed (10 baseline + 14 additive); dart analyze clean
real_device: "not applicable — pure-Dart package; transports are exercised through the shipped InMemoryTransport plus a scripted failure/result fake, with no platform channel, network, or clock dependency"
---

# TDD Verification: 001-messaging-port — the channel-routed messaging suite

**Verdict: PASS.** Every one of the 14 behaviors is `PROVEN` with an
observed-failing test first (deliberate-mutant protocol, this ecosystem's
brownfield precedent), all 9 FRs are covered end-to-end through the port's
real public API, and the deliberate-mutant sweep killed 14/14 injected
mutants with zero survivors. The suite is additive: the shipped 9-test suite
plus init's bootstrap smoke test remain untouched and green (24 passed
total).

## Test-first evidence

The port shipped implemented, so no cycle could produce an honest
no-implementation red. Each behavior's red is therefore established the way
this ecosystem's brownfield specs did (see `zuraffa_auth` spec
`001-auth-port`): the test is written first and observed green on the clean
tree, then a deliberate mutant is injected into the subject, the targeted
test is observed failing through the profile's single command, and the
mutant is reverted with byte-for-byte verification. All 14 injections,
observations, and reverts are recorded per-cycle in `tdd/cycle-log.md` and
as a machine-readable matrix in `tdd/mutant-run.md`. The runner refuses to
proceed if a baseline test fails on the clean tree, if a mutant's anchor is
not unique in its file, or if a revert drifts — the matrix is trustworthy by
construction, not by assertion.

## Coverage against the criteria

- **FR-001 (outbound defaults)** — U1 (const-constructible, empty subject,
  empty metadata).
- **FR-002 (InMemoryTransport send contract)** — U2 (deterministic
  `msg-<channel>-<n>` sequence), U3 (verbatim sender/recipient/subject
  mapping, sent state, stamped sentAt); the blocked-recipient typed error
  and nothing-recorded guarantee are pinned by the shipped suite.
- **FR-003 (recorder acknowledge)** — U4 (every id recorded, always true).
- **FR-004 (routing/replacement/typed error)** — basic paths pinned by the
  shipped suite; the spec records the demarcation. No gap.
- **FR-005 (verbatim error surfacing + send identity)** — U5 (typed
  undeliverable surfaces verbatim, history stays clean), U6 (arbitrary
  transport exceptions never wrapped), U7 (the returned instance is the
  recorded instance).
- **FR-006 (unmodifiable snapshots)** — U8 (history), U9 (channels,
  stable under replacement).
- **FR-007 (prefix receipt routing)** — U10 (non-conforming and unknown
  ids read as unknown), U11 (replacement transport acknowledges its
  predecessor's ids — the seam the shipped `markRead` test does not
  exercise).
- **FR-008 (composition root)** — U12 (lazy singleton identity).
- **FR-009 (entity contracts)** — U13 (exact seven-state vocabulary),
  U14 (full-field round-trip, copyWith selectivity, field-based equality).

## Quality notes

- The suite exercises the real public API only. The one generated-file
  mutant (U14) is injected by the matrix runner into the subject the
  round-trip contract owns; the test itself stays on the public surface.
- U11 pins the prefix router's current contract (receipts follow the
  channel, not the transport instance) — including the replacement case —
  and the spec explicitly leaves prefix-ambiguous channel names out of
  scope, so the pinned verdict is not load-bearing for behavior v1 does not
  promise.
- No clock injection exists on `sentAt` (the transport stamps
  `DateTime.now()`); the suite asserts presence and round-trip fidelity,
  not wall-clock values — keeping it deterministic without touching
  production code.
- Known smell count: 0 high-severity.

## Tooling note (mutation scope)

The mutation score reflects the deliberate-mutant sweep (14/14 killed) over
the service, the InMemory transport, the transport contract, the
delivery-state enum, and the generated `Message` serializers — the feature's
full subject surface. The `mutation_test` dev_dependency is pinned at
`^1.8.0` (raised on master by the maintainer following zuraffa#755) so a
future `zfa tdd verify` run composes with the toolchain's v1.8.0+ report
parser; automating the sweep through it is follow-up work, not a gap in this
audit.
