---
feature: 001-messaging-port
loop: inside-out # service library; the public API is the test surface
profile: .specify/memory/tdd-profile.md # dart stack profile (dart test)
spec_criteria: 9 # the 9 FRs (FR-001..FR-009) act as the criteria
planned_at: c905bca # short SHA the list was derived from (master)
updated_at: c905bca
suite_baseline: green # 10/10 at planning (9 shipped tests + init's bootstrap smoke) after the baseline-artifact repair
---

# Test List: 001-messaging-port

> Derived from `spec.md`. The feature is **brownfield**: the port shipped
> with `9be59e3` carrying 9 tests (send, blocking, acknowledge, channel
> routing, last-wins replacement, history order, basic markRead, GetIt
> wiring — see `test/messaging_test.dart`). Every behavior below is
> **additive gap coverage** over the untested surface, written test-first
> per the repo's TDD workflow, in `test/messaging_suite_test.dart` (the
> shipped suite is untouched). Because the implementation already exists,
> each cycle's honest-red is validated the way this ecosystem's earlier
> brownfield specs were: where a test passes on first run, a deliberate
> mutant is injected into the subject, the test is observed failing via the
> profile's single command (`dart test test/messaging_suite_test.dart
> --plain-name "<id>:"`), and the mutant is reverted (recorded in the cycle
> log).

## Outer loop: acceptance behaviors

None. `inside-out` library — the public API (`MessagingService`,
`MessageTransport`, `InMemoryTransport`, `OutboundMessage`, the generated
`Message`) is the test surface; there is no user-visible outer loop.

## Inner loop: unit behaviors

Grouped by the component from the implementation that owns them.

### `lib/src/domain/transport/message_transport.dart` (FR-001)

| id | behavior                                                                                          | traces | kind    | state   | test |
| --- | ------------------------------------------------------------------------------------------------- | ------ | ------- | ------- | ---- |
| U1  | `OutboundMessage` is const-constructible with `subject: ''` and `metadata: {}` defaults            | FR-001 | example | PENDING | `test/messaging_suite_test.dart` |

### `lib/src/data/transport/in_memory_transport.dart` (FR-002, FR-003)

| id | behavior                                                                                          | traces | kind    | state   | test |
| --- | ------------------------------------------------------------------------------------------------- | ------ | ------- | ------- | ---- |
| U2  | ids follow the deterministic per-instance sequence `msg-<channel>-0`, `-1`, … in send order        | FR-002 | example | PENDING | `test/messaging_suite_test.dart` |
| U3  | the sent `Message` carries sender/recipient/subject verbatim (full field mapping)                  | FR-002 | example | PENDING | `test/messaging_suite_test.dart` |
| U4  | `acknowledge` records every id and reports `true` (best-effort recorder)                           | FR-003 | example | PENDING | `test/messaging_suite_test.dart` |

### `lib/src/messaging_service.dart` — send surface (FR-004, FR-005)

| id | behavior                                                                                          | traces | kind    | state   | test |
| --- | ------------------------------------------------------------------------------------------------- | ------ | ------- | ------- | ---- |
| U5  | a transport's undeliverable failure surfaces verbatim and the failed send never enters history     | FR-005 | example | PENDING | `test/messaging_suite_test.dart` |
| U6  | a transport's arbitrary (non-typed) exception propagates verbatim — never wrapped or converted     | FR-005 | example | PENDING | `test/messaging_suite_test.dart` |
| U7  | `send` returns the same `Message` instance that entered the transport's record and the history     | FR-005 | example | PENDING | `test/messaging_suite_test.dart` |

### `lib/src/messaging_service.dart` — history + channels (FR-006)

| id | behavior                                                                                          | traces | kind    | state   | test |
| --- | ------------------------------------------------------------------------------------------------- | ------ | ------- | ------- | ---- |
| U8  | `history` is an unmodifiable snapshot — external mutation throws and never leaks                    | FR-006 | example | PENDING | `test/messaging_suite_test.dart` |
| U9  | `channels` is an unmodifiable snapshot of current registrations, stable under replacement           | FR-006 | example | PENDING | `test/messaging_suite_test.dart` |

### `lib/src/messaging_service.dart` — receipt routing (FR-007)

| id | behavior                                                                                          | traces | kind    | state   | test |
| --- | ------------------------------------------------------------------------------------------------- | ------ | ------- | ------- | ---- |
| U10 | a history id whose prefix matches no registered channel reads as unknown (`markRead` → false)      | FR-007 | example | PENDING | `test/messaging_suite_test.dart` |
| U11 | `markRead` routes by the `msg-<channel>-` prefix to the CURRENT transport — a replacement acknowledges its predecessor's ids | FR-007 | example | PENDING | `test/messaging_suite_test.dart` |

### `lib/src/messaging_service.dart` — composition root (FR-008)

| id | behavior                                                                                          | traces | kind    | state   | test |
| --- | ------------------------------------------------------------------------------------------------- | ------ | ------- | ------- | ---- |
| U12 | `registerMessagingDependencies` registers a lazy singleton — repeated resolution yields the same instance | FR-008 | example | PENDING | `test/messaging_suite_test.dart` |

### Entity contracts — generated model + vocabulary (FR-009)

| id | behavior                                                                                          | traces | kind    | state   | test |
| --- | ------------------------------------------------------------------------------------------------- | ------ | ------- | ------- | ---- |
| U13 | `MessageDeliveryState` exposes exactly the seven lifecycle states                                  | FR-009 | example | PENDING | `test/messaging_suite_test.dart` |
| U14 | `Message` round-trips `toJson` → `fromJson` preserving every field; `copyWith` replaces only given fields; equality is field-based | FR-009 | example | PENDING | `test/messaging_suite_test.dart` |

## Coverage notes

- FR-004's basic routing/replacement/typed-error paths are pinned by the
  shipped suite (`test/messaging_service.dart` groups `MessagingService —
  channel routing`); the additive scope above covers the semantics the
  shipped tests leave open.
- U5–U7 pin the send surface's error and identity semantics; U10–U11 pin
  the receipt router's prefix contract, including the replacement case the
  shipped `markRead` test does not exercise.
- U13–U14 pin the vocabulary and the generated entity contracts the same
  way the auth suite pins its entities.
