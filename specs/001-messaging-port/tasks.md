# Tasks: 001-messaging-port

Brownfield gap coverage. The port shipped with `9be59e3` (9 tests over send,
blocking, routing, replacement, history order, basic receipts, wiring) and a
`tdd init` baseline commit (`c905bca`); this feature pins the rest.

## 1. Baseline hygiene (prerequisite repairs)

- [x] 1.1 Repair the generated tdd-profile's command bullets (stray
      trailing quotes) and align the Keys `single` on `--plain-name` —
      inherited generator defect, tracked upstream as zuraffa#756.
- [x] 1.2 Tidy the pubspec dev_dependencies section layout (blank-line
      splicing wart) — inherited generator defect, tracked upstream as
      zuraffa#755 (secondary).
- [x] 1.3 Confirmed `mutation_test: ^1.8.0` already pinned (raised on
      master by the maintainer following zuraffa#755) — no change needed.
- [x] 1.4 Green baseline confirmed: 10/10 (9 shipped + bootstrap smoke),
      `dart analyze` clean, deps resolve (single path dep: `../zuraffa`).

## 2. Spec + test list

- [x] 2.1 Write `specs/001-messaging-port/spec.md` (9 FRs over the
      untested surface; FR-004's basic paths explicitly scoped to the
      shipped suite).
- [x] 2.2 Derive `specs/001-messaging-port/tdd/test-list.md` — 14
      inner-loop behaviors (U1–U14), 6-col extension dialect, traces to
      FRs.

## 3. Cycles

- [x] 3.1 U1 outbound defaults (FR-001)
- [x] 3.2 U2–U4 InMemoryTransport contracts: id sequence, field mapping,
      recorder acknowledge (FR-002, FR-003)
- [x] 3.3 U5–U7 send surface: verbatim undeliverable + clean history,
      verbatim arbitrary exceptions, send identity (FR-005)
- [x] 3.4 U8–U9 unmodifiable snapshots: history, channels (FR-006)
- [x] 3.5 U10–U11 receipt routing: non-conforming ids, replacement
      acknowledgment (FR-007)
- [x] 3.6 U12 composition root lazy singleton (FR-008)
- [x] 3.7 U13–U14 entity contracts: delivery-state vocabulary, Message
      round-trip/copyWith/equality (FR-009)
- [x] 3.8 Deliberate-mutant sweep over all 14 behaviors — 14/14 KILLED,
      0 SURVIVED (`tdd/mutant-run.md`; runner:
      `scripts/mutant_matrix_messaging.py` in the agent workspace,
      protocol in the cycle log).

## 4. Evidence audit

- [x] 4.1 `tdd/cycle-log.md` — 14 cycles, honest-red protocol recorded.
- [x] 4.2 `tdd/mutant-run.md` — machine-readable matrix.
- [x] 4.3 `tdd/verification.md` — rubric audit, verdict PASS.
- [x] 4.4 Misfire issue filed (inherited baseline defects, cross-linked
      upstream); PR opens referencing it.
