# Feature Specification: messaging-port — the channel-routed messaging suite

**Template Version**: `zuraffa-1.0`

**Feature Branch**: `001-messaging-port`

**Created**: 2026-09-02

**Status**: Approved (brownfield: the port shipped with `9be59e3` carrying a partial suite; this feature brings the full behavioral surface under the TDD discipline on the zuraffa-1.0 template)

**Input**: User description: "Interface-based messaging for the Zuraffa ecosystem — any messaging backend (SMS gateway, push service, SMTP, chat webhook) implements MessageTransport behind one channel-routed facade."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - A send through the channel-routed facade (Priority: P1)

An app sends a message through `MessagingService.send` naming a channel; the transport registered for that channel persists and returns the domain `Message`, and the send enters the service history. Unregistered channels and undeliverable recipients are typed, verbatim failures — never swallowed.

**Why this priority**: sending is the package's core value; every other behavior (receipts, history, replacement) hangs off a successful send.

**Independent Test**: Can be fully tested by registering an `InMemoryTransport` on a fresh `MessagingService`, sending an `OutboundMessage`, and asserting the persisted message's id sequence, field mapping, state, history entry — plus the typed failures for unregistered channels and blocked recipients. Delivers: the send contract apps build on.

**Acceptance Scenarios**:

1. **Given** a `MessagingService` with an `InMemoryTransport` registered for channel `sms` and an outbound message with sender, recipient, subject, and body, **When** the app sends through `send('sms', outbound)` twice, **Then** each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history.
   **Type**: acceptance
2. **Given** a `MessagingService` with no transport registered for channel `push`, **When** the app sends through `send('push', outbound)`, **Then** the typed `MessagingException` with code `no_transport` is thrown.
   **Type**: acceptance
3. **Given** an `InMemoryTransport` whose `blockedRecipients` contains the target recipient, **When** the app sends to that recipient through the service, **Then** the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history.
   **Type**: acceptance

---

### User Story 2 - Read receipts and send history (Priority: P2)

After sends succeed, the app marks messages read and reads the send history. Receipts route by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — a replacement transport acknowledges its predecessor's ids. History and channels are unmodifiable snapshots.

**Why this priority**: receipts and history are the package's observable record; without prefix-routed receipts the facade cannot abstract transport-specific acknowledgment.

**Independent Test**: Can be fully tested by sending through a transport, replacing it, and calling `markRead` with the predecessor's id — asserting the replacement's acknowledgment log — plus `markRead` on unknown ids, and the unmodifiability of `history` and `channels`. Delivers: the receipt and history contract.

**Acceptance Scenarios**:

1. **Given** a message sent through a transport that was later replaced by another on the same channel, **When** the app calls `markRead(message.id)`, **Then** the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true.
   **Type**: acceptance
2. **Given** a `MessagingService` with at least one registered channel, **When** the app calls `markRead` with an unknown id or a history id whose prefix matches no registered channel, **Then** it completes false without touching any transport.
   **Type**: acceptance
3. **Given** a `MessagingService` with successful sends and registrations, **When** the app mutates the `history` or `channels` snapshot it obtained earlier, **Then** the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations.
   **Type**: acceptance

---

### User Story 3 - Swappable transports behind one facade (Priority: P2)

Transports are swappable per channel: a later registration replaces the earlier one (last wins), and the composition root registers the service as a lazy singleton so repeated resolution yields the identical instance.

**Why this priority**: swappability is the datasource-pattern promise — the reason transports are an interface at all.

**Independent Test**: Can be fully tested by registering two transports on the same channel in sequence and asserting the second owns subsequent sends while `channels` stays stable, and by resolving `MessagingService` twice from GetIt and asserting identity. Delivers: the swap-and-wire contract.

**Acceptance Scenarios**:

1. **Given** two transports registered for the same channel in sequence, **When** the app sends on that channel, **Then** only the later transport receives the send, and the `channels` snapshot remains a single stable key.
   **Type**: acceptance
2. **Given** a GetIt container wired by `registerMessagingDependencies`, **When** `MessagingService` is resolved twice, **Then** both resolutions yield the identical instance.
   **Type**: acceptance

---

### User Story 4 - The entity vocabulary (Priority: P3)

The delivery lifecycle is a closed seven-state vocabulary, and the `Message` entity is a well-behaved value object: JSON round-trips preserve every field, `copyWith` replaces only the given fields, and equality is field-based.

**Why this priority**: the entity contracts underpin every transport adapter's persistence path, but they are generated surfaces — pinned once and stable.

**Independent Test**: Can be fully tested by exercising `MessageDeliveryState.values`, a `toJson` → `fromJson` round-trip, a `copyWith` with a single field, and field-based equality on constructed pairs. Delivers: the entity contract adapters evolve against.

**Acceptance Scenarios**:

1. **Given** the `MessageDeliveryState` vocabulary, **When** its values are enumerated, **Then** exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist.
   **Type**: acceptance
2. **Given** a fully-populated `Message`, **When** it round-trips `toJson` then `fromJson`, then `copyWith` replaces one field and two instances differing in no field are compared, **Then** every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based.
   **Type**: acceptance

---

### Edge Cases

- What happens when the subject is omitted on an `OutboundMessage`? It defaults to the empty string (metadata to an empty map) — minimal send sites need only sender, recipient, and body.
- What happens when a transport throws an arbitrary (non-typed) exception? It propagates verbatim — never wrapped, swallowed, or converted — and the failed send never enters the history.
- What happens when `InMemoryTransport.acknowledge` is called? It records every acknowledged id and reports `true` — best-effort recorder semantics.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body.
            traces: MessageTransport
- **FR-002**: `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing.
            traces: MessageTransport.send, Message
- **FR-003**: `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics.
            traces: MessageTransport.acknowledge
- **FR-004**: `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`.
            traces: MessagingService.send
- **FR-005**: Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.
            traces: MessagingService.send, MessageTransport.send
- **FR-006**: `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations.
            traces: MessagingService.send
- **FR-007**: `MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id.
            traces: MessagingService.markRead
- **FR-008**: The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.
            traces: MessagingService.register
- **FR-009**: Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.
            traces: Message

## Layer Contracts

**Domain**:
- `MessageTransport`: `send(OutboundMessage) -> Message`, `acknowledge(String) -> bool`
- `MessagingService`: `send(String, OutboundMessage) -> Message`, `markRead(String) -> bool`, `register(MessageTransport) -> void`

### Key Entities

| Entity | Fields | Purpose |
| -- | -- | -- |
| Message | `id: String`, `senderId: String`, `recipientId: String`, `subject: String`, `body: String`, `sentAt: int`, `state: MessageDeliveryState` | The persisted delivery record a transport returns and history keeps |

## Lanes *(include when the feature splits engine vs. skin)*

```yaml
Lanes:
  - lane: CORE
    behaviors: [A1-A10, U1-U9, contract:A1 (MessageTransport.send takes an OutboundMessage and returns the persisted Message — the transport adapter send contract), contract:A2 (MessageTransport.acknowledge takes a message id and returns bool — the transport receipt contract), contract:A3 (MessagingService.send takes a channel and an OutboundMessage and returns Message — the channel-routed facade send contract), contract:A4 (MessagingService.markRead takes a message id and returns bool — the prefix-routed receipt contract), contract:A5 (MessagingService.register takes a MessageTransport and returns void — the last-wins registration contract)]
    flutter_allowed: false
```

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Every FR-001..FR-009 behavior is pinned by an automated test in the repo's TDD suite, and the full suite passes.
- **SC-002**: A transport swap (register → send → replace → markRead) is exercised end-to-end without touching the facade.
- **SC-003**: No behavior in the plan remains PENDING after the cycle; the verification audit records the mutation evidence.

## Assumptions

- Real transport adapters (HTTP gateways, push services) are out of scope — transports are the plug-in seam; their transports live outside this package.
- Prefix-ambiguous channel names (one channel a dash-separated prefix of another) are not pinned by v1; `markRead`'s prefix router matches the first registered channel whose `msg-<channel>-` prefix fits.
- `OutboundMessage.metadata` is transport-internal input; it does not surface on the persisted `Message`.
- Delivery retry/receipt lifecycle beyond `acknowledge` is transport-owned; the state vocabulary exists (FR-009) but transitions are not service-owned.
