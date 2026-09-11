# Engine Plan: 001-messaging-port (CORE + BOTH)

The engine lane (issue #1000): pure Dart — behaviors whose lane is CORE or BOTH. The noFlutter guard rejects any behavior that references Flutter at plan time, so this file stays engine-only.

## Outer loop: acceptance behaviors

One per acceptance criterion in `spec.md`.

| id | behavior | traces | state |
| -- | -------- | ------ | ----- |
| A1 | each returned `Message` carries the deterministic per-instance ids `msg-sms-0` then `msg-sms-1`, the sender/recipient/subject/body verbatim, state `sent`, a stamped `sentAt`, and the identical instance appears in the service history. | AC-1 | PENDING |
| A2 | the typed `MessagingException` with code `no_transport` is thrown. | AC-2 | PENDING |
| A3 | the typed `MessagingException` with code `undeliverable` surfaces verbatim, nothing is recorded on the transport, and the failed send never enters the history. | AC-3 | PENDING |
| A4 | the current transport acknowledges the id — its acknowledgment log records it — and `markRead` completes true. | AC-4 | PENDING |
| A5 | it completes false without touching any transport. | AC-5 | PENDING |
| A6 | the mutation throws, the service state is untouched, and earlier snapshots never observe later registrations. | AC-6 | PENDING |
| A7 | only the later transport receives the send, and the `channels` snapshot remains a single stable key. | AC-7 | PENDING |
| A8 | both resolutions yield the identical instance. | AC-8 | PENDING |
| A9 | exactly the seven lifecycle states `queued`, `sending`, `sent`, `delivered`, `read`, `failed`, and `cancelled` exist. | AC-9 | PENDING |
| A10 | every field survives the round-trip, `copyWith` replaces only the given field, and equality is field-based. | AC-10 | PENDING |

## Inner loop: unit behaviors

One per functional requirement in `spec.md`.

| id | behavior | traces | state |
| -- | -------- | ------ | ----- |
| U1 | `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body. | FR-001, MessageTransport.send | PENDING |
| U2 | `InMemoryTransport.send` MUST persist a `Message` whose id follows the deterministic per-instance sequence `msg-<channel>-<n>` counting from 0 in send order, whose sender, recipient, subject, and body carry verbatim from the outbound message, whose `state` is `sent`, and whose `sentAt` is stamped; a blocked recipient raises the typed `MessagingException.undeliverable` and records nothing. | FR-002, MessageTransport.send, Message | PENDING |
| U3 | `InMemoryTransport.acknowledge` MUST record every acknowledged id and report `true` — the pure-Dart adapter always applies receipts with best-effort recorder semantics. | FR-003, MessageTransport.acknowledge | PENDING |
| U4 | `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel raises the typed `MessagingException.noTransport`. | FR-004, MessagingService.send | PENDING |
| U5 | Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history. | FR-005, MessagingService.send, MessageTransport.send | PENDING |
| U6 | `MessagingService.history` MUST be the send-ordered record of successful sends exposed as an unmodifiable snapshot, and `MessagingService.channels` MUST be an unmodifiable snapshot of the current registration keys — stable under last-wins replacement, with earlier-obtained snapshots never observing later registrations. | FR-006, MessagingService.send | PENDING |
| U7 | `MessagingService.markRead` MUST route receipts by the `msg-<channel>-` id prefix to the transport CURRENTLY registered for that channel — so a replacement transport acknowledges its predecessor's ids — while a history id whose prefix matches no registered channel returns `false`, as does an unknown id. | FR-007, MessagingService.markRead | PENDING |
| U8 | The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance. | FR-008, MessagingService.register | PENDING |
| U9 | Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toJson` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based. | FR-009, Message | PENDING |
| contract:A1 | MessageTransport.send takes an OutboundMessage and returns the persisted Message — the transport adapter send contract | LANE:CORE | PENDING |
| contract:A2 | MessageTransport.acknowledge takes a message id and returns bool — the transport receipt contract | LANE:CORE | PENDING |
| contract:A3 | MessagingService.send takes a channel and an OutboundMessage and returns Message — the channel-routed facade send contract | LANE:CORE | PENDING |
| contract:A4 | MessagingService.markRead takes a message id and returns bool — the prefix-routed receipt contract | LANE:CORE | PENDING |
| contract:A5 | MessagingService.register takes a MessageTransport and returns void — the last-wins registration contract | LANE:CORE | PENDING |

## Key entities

| entity | fields | purpose |
| ------ | ------ | ------- |
| Message | id: String, senderId: String, recipientId: String, subject: String, body: String, sentAt: int, state: MessageDeliveryState | The persisted delivery record a transport returns and history keeps |

## Layer contracts

### Domain

- `MessageTransport`: `send(OutboundMessage) -> Message`, `acknowledge(String) -> bool`
- `MessagingService`: `send(String, OutboundMessage) -> Message`, `markRead(String) -> bool`, `register(MessageTransport) -> void`

## Routing provenance

Per-behavior routing decisions (issue #951): what each decision consulted — a declared marker/contract row, or the labeled legacy fallback to migrate.

route: A1 -> acceptance lane [declared: type marker, spec line 26]
route: A2 -> acceptance lane [declared: type marker, spec line 28]
route: A3 -> acceptance lane [declared: type marker, spec line 30]
route: A4 -> acceptance lane [declared: type marker, spec line 45]
route: A5 -> acceptance lane [declared: type marker, spec line 47]
route: A6 -> acceptance lane [declared: type marker, spec line 49]
route: A7 -> acceptance lane [declared: type marker, spec line 64]
route: A8 -> acceptance lane [declared: type marker, spec line 66]
route: A9 -> acceptance lane [declared: type marker, spec line 81]
route: A10 -> acceptance lane [declared: type marker, spec line 83]
route: U1 -> unit lane [declared: contract row: MessageTransport, spec line 119]
route: U2 -> unit lane (entity pipeline: Message) [declared: contract row: MessageTransport, spec line 119]
route: U3 -> unit lane [declared: contract row: MessageTransport, spec line 119]
route: U4 -> unit lane [declared: contract row: MessagingService, spec line 120]
route: U5 -> unit lane [declared: contract row: MessagingService, spec line 120]
route: U6 -> unit lane [declared: contract row: MessagingService, spec line 120]
route: U7 -> unit lane [declared: contract row: MessagingService, spec line 120]
route: U8 -> unit lane [declared: contract row: MessagingService, spec line 120]
route: U9 -> unit lane (entity pipeline: Message) [declared: contract row: Message, spec line 126]
route: contract:A1 -> contract lane [declared: MessageTransport]
route: contract:A2 -> contract lane [declared: MessageTransport]
route: contract:A3 -> contract lane [declared: MessagingService]
route: contract:A4 -> contract lane [declared: MessagingService]
route: contract:A5 -> contract lane [declared: MessagingService]


