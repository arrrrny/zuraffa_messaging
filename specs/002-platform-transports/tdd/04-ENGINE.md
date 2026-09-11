# Engine Plan: 002-platform-transports (CORE + BOTH)

The engine lane (issue #1000): pure Dart — behaviors whose lane is CORE or BOTH. The noFlutter guard rejects any behavior that references Flutter at plan time, so this file stays engine-only.

## Outer loop: acceptance behaviors

One per acceptance criterion in `spec.md`.

| id | behavior | traces | state |
| -- | -------- | ------ | ----- |
| A1 | the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history. | AC-1 | PENDING |
| A2 | the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side. | AC-2 | PENDING |
| A3 | the bridge receives method `acknowledge` with the message id and the receipt completes `true`. | AC-3 | PENDING |
| A4 | the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty. | AC-4 | PENDING |
| A5 | the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty. | AC-5 | PENDING |
| A6 | the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract. | AC-6 | PENDING |
| A7 | the records decode to `Message` values in native order — the native send log observed verbatim. | AC-7 | PENDING |
| A8 | all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar. | AC-8 | PENDING |
| A9 | the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table. | AC-9 | PENDING |

## Inner loop: unit behaviors

One per functional requirement in `spec.md`.

| id | behavior | traces | state |
| -- | -------- | ------ | ----- |
| U1 | The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`. | FR-001, MessagingBridge.invoke | PENDING |
| U2 | `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim. | FR-002, BridgeTransport.send, Message | PENDING |
| U3 | A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history. | FR-003, BridgeTransport.send | PENDING |
| U4 | `BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`. | FR-004, BridgeTransport.acknowledge | PENDING |
| U5 | `BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract. | FR-005, BridgeTransport.sentLogs, BridgeTransport.blockRecipient, BridgeTransport.reset | PENDING |
| U6 | A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. | FR-006, BridgeTransport.send, Message | PENDING |
| U7 | The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`. | FR-007, MessagingBridge.invoke | PENDING |
| U8 | The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording. | FR-008, MessagingBridge.invoke | PENDING |
| contract:A1 | MessagingBridge.invoke takes a method name and arguments and returns the platform reply — the host-side bridge seam contract | LANE:CORE | PENDING |
| contract:A2 | BridgeTransport.send takes an OutboundMessage and returns the decoded Message — the native send contract | LANE:CORE | PENDING |
| contract:A3 | BridgeTransport.acknowledge takes a message id and returns the native verdict — the native receipt contract | LANE:CORE | PENDING |
| contract:A4 | BridgeTransport.blockRecipient takes a recipient and returns void — the native scripting contract | LANE:CORE | PENDING |
| contract:A5 | BridgeTransport.sentLogs returns the ordered native send log — the native observation contract | LANE:CORE | PENDING |
| contract:A6 | BridgeTransport.reset clears the native store — the harness reset contract | LANE:CORE | PENDING |

## Key entities

| entity | fields | purpose |
| ------ | ------ | ------- |
| Message | id: String, senderId: String, recipientId: String, subject: String, body: String, sentAt: int, state: MessageDeliveryState | The persisted delivery record decoded from the native reply |

## External dependencies

| dependency | type | contract | mock priority |
| ---------- | ---- | -------- | ------------- |
| SharedPreferences | storage | `get(String) -> Object?`, `set(String, Object?) -> void` | native-real |
| UserDefaults | storage | `objectForKey(String) -> Object?`, `setObjectForKey(String, Object?) -> void` | native-real |

## Layer contracts

### Domain

- `MessagingBridge`: `invoke(String, Object?) -> Object?`
### Data

- `BridgeTransport`: `send(OutboundMessage) -> Message`, `acknowledge(String) -> bool`, `blockRecipient(String) -> void`, `sentLogs() -> List<Message>`, `reset() -> void`

## Routing provenance

Per-behavior routing decisions (issue #951): what each decision consulted — a declared marker/contract row, or the labeled legacy fallback to migrate.

route: A1 -> acceptance lane [declared: type marker, spec line 26]
route: A2 -> acceptance lane [declared: type marker, spec line 28]
route: A3 -> acceptance lane [declared: type marker, spec line 30]
route: A4 -> acceptance lane [declared: type marker, spec line 45]
route: A5 -> acceptance lane [declared: type marker, spec line 47]
route: A6 -> acceptance lane [declared: type marker, spec line 62]
route: A7 -> acceptance lane [declared: type marker, spec line 64]
route: A8 -> acceptance lane [declared: type marker, spec line 79]
route: A9 -> acceptance lane [declared: type marker, spec line 81]
route: U1 -> unit lane [declared: contract row: MessagingBridge, spec line 115]
route: U2 -> unit lane (entity pipeline: Message) [declared: contract row: BridgeTransport, spec line 118]
route: U3 -> unit lane [declared: contract row: BridgeTransport, spec line 118]
route: U4 -> unit lane [declared: contract row: BridgeTransport, spec line 118]
route: U5 -> unit lane [declared: contract row: BridgeTransport, spec line 118]
route: U6 -> unit lane (entity pipeline: Message) [declared: contract row: BridgeTransport, spec line 118]
route: U7 -> unit lane [declared: contract row: MessagingBridge, spec line 115]
route: U8 -> unit lane [declared: contract row: MessagingBridge, spec line 115]
route: contract:A1 -> contract lane [declared: MessagingBridge]
route: contract:A2 -> contract lane [declared: BridgeTransport]
route: contract:A3 -> contract lane [declared: BridgeTransport]
route: contract:A4 -> contract lane [declared: BridgeTransport]
route: contract:A5 -> contract lane [declared: BridgeTransport]
route: contract:A6 -> contract lane [declared: BridgeTransport]


