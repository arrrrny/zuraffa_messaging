# Traceability: 001-messaging-port

Coverage proof for `zfa tdd plan` (bug #846): every FR/AC requirement statement maps to a behavior row or an explicit manual declaration. Verify re-checks the hash — a spec edited after plan is drift (exit 3, re-plan required).

<!-- tdd:traceability
spec-hash: sha256:242bc8c070738d6161f274111f5c328466fe718dc5aa544af1d09dce77f2c4ac
statements: 19
automated: 19
manual: 0
open-gaps: 0
-->

| requirement | line | statement | behavior | status |
| --- | --- | --- | --- | --- |
| AC-1 | 25 | 1. **Given** a `MessagingService` with an `InMemoryTransport` registered for channel `sms` and an outbound message with sender, recipient, subject, and body, **When** the app sends through `send('sms', outbound)` twice, **Then** each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history. | A1 | automated |
| AC-2 | 27 | 2. **Given** a `MessagingService` with no transport registered for channel `push`, **When** the app sends through `send('push', outbound)`, **Then** the typed `MessagingException` with code `no_transport` is thrown. | A2 | automated |
| AC-3 | 29 | 3. **Given** an `InMemoryTransport` whose `blockedRecipients` contains the target recipient, **When** the app sends to that recipient through the service, **Then** the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history. | A3 | automated |
| AC-4 | 44 | 1. **Given** a message sent through a transport that was later replaced by another on the same channel, **When** the app calls `markRead(message.id)`, **Then** the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true. | A4 | automated |
| AC-5 | 46 | 2. **Given** a `MessagingService` with at least one registered channel, **When** the app calls `markRead` with an unknown id or a history id whose prefix matches no registered channel, **Then** it completes false without touching any transport. | A5 | automated |
| AC-6 | 48 | 3. **Given** a `MessagingService` with successful sends and registrations, **When** the app mutates the `history` or `channels` snapshot it obtained earlier, **Then** the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations. | A6 | automated |
| AC-7 | 63 | 1. **Given** two transports registered for the same channel in sequence, **When** the app sends on that channel, **Then** only the later transport receives the send, and the `channels` snapshot remains a single stable key. | A7 | automated |
| AC-8 | 65 | 2. **Given** a GetIt container wired by `registerMessagingDependencies`, **When** `MessagingService` is resolved twice, **Then** both resolutions yield the identical instance. | A8 | automated |
| AC-9 | 80 | 1. **Given** the `MessageDeliveryState` vocabulary, **When** its values are enumerated, **Then** exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist. | A9 | automated |
| AC-10 | 82 | 2. **Given** a fully-populated `Message`, **When** it round-trips `toJson` then `fromJson`, then `copyWith` replaces one field and two instances differing in no field are compared, **Then** every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based. | A10 | automated |
| FR-001 | 97 | - **FR-001**: `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. | U1 | automated |
| FR-002 | 99 | - **FR-002**: `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing. | U2 | automated |
| FR-003 | 101 | - **FR-003**: `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics. | U3 | automated |
| FR-004 | 103 | - **FR-004**: `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`. | U4 | automated |
| FR-005 | 105 | - **FR-005**: Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history. | U5 | automated |
| FR-006 | 107 | - **FR-006**: `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations. | U6 | automated |
| FR-007 | 109 | - **FR-007**: `MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id. | U7 | automated |
| FR-008 | 111 | - **FR-008**: The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance. | U8 | automated |
| FR-009 | 113 | - **FR-009**: Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based. | U9 | automated |

