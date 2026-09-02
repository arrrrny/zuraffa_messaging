# Deliberate-mutant red evidence (spec 001-messaging-port)

| behavior | mutant | baseline | mutant | revert | verdict |
| --- | --- | --- | --- | --- | --- |
| U1 | `OutboundMessage.subject` default degraded to `'no-subject'` | baseline PASS | mutant KILLED | revert PASS | OK |
| U2 | id sequence strengthened (`_sequence++` → `++_sequence`) — ids start at 1 | baseline PASS | mutant KILLED | revert PASS | OK |
| U3 | senderId mapping replaced with the constant `'unknown'` | baseline PASS | mutant KILLED | revert PASS | OK |
| U4 | `acknowledge` flipped to `return false` — receipts never applied | baseline PASS | mutant KILLED | revert PASS | OK |
| U5 | `send` swallows `MessagingException`, returns a synthesized failed Message | baseline PASS | mutant KILLED | revert PASS | OK |
| U6 | `send` wraps every transport failure as `no_transport` | baseline PASS | mutant KILLED | revert PASS | OK |
| U7 | `send` returns `sent.copyWith()` — equal-but-distinct instance | baseline PASS | mutant KILLED | revert PASS | OK |
| U8 | `history` getter drops `List.unmodifiable` — live, mutable list | baseline PASS | mutant KILLED | revert PASS | OK |
| U9 | `channels` getter returns the live keys view | baseline PASS | mutant KILLED | revert PASS | OK |
| U10 | unknown-transport guard flipped to `return true` | baseline PASS | mutant KILLED | revert PASS | OK |
| U11 | receipt routing filter weakened to `startsWith('msg-')` — first-registered wins | baseline PASS | mutant KILLED | revert PASS | OK |
| U12 | composition root degraded from `registerLazySingleton` to `registerFactory` | baseline PASS | mutant KILLED | revert PASS | OK |
| U13 | `read` delivery state renamed to `seen` | baseline PASS | mutant KILLED | revert PASS | OK |
| U14 | generated `toJson` maps `'sentAt': 0` — round-trip loses the timestamp | baseline PASS | mutant KILLED | revert PASS | OK |

Matrix: **14/14 KILLED, 0 SURVIVED.** Runner:
`scripts/mutant_matrix_messaging.py` (agent workspace; protocol: per-behavior
targeted run via the profile's single command —
`dart test test/messaging_suite_test.dart --plain-name "<id>:"` — baseline
must PASS on the clean tree, the injected mutant must FAIL, and the subject
is restored via `git checkout --` with byte-for-byte verification).
