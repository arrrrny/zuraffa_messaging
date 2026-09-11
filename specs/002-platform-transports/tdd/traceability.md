# Traceability: 002-platform-transports

Coverage proof for `zfa tdd plan` (bug #846): every FR/AC requirement statement maps to a behavior row or an explicit manual declaration. Verify re-checks the hash — a spec edited after plan is drift (exit 3, re-plan required).

<!-- tdd:traceability
spec-hash: sha256:05d83a8360466fc27c9494ab74ae0b44c073cef474678b12f313ac655829f15a
statements: 17
automated: 17
manual: 0
open-gaps: 0
-->

| requirement | line | statement | behavior | status |
| --- | --- | --- | --- | --- |
| AC-1 | 25 | 1. **Given** a `BridgeTransport` for channel `sms` over a bridge whose scripted `send` reply is a persisted record map, **When** the app sends an `OutboundMessage` through `MessagingService`, **Then** the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history. | A1 | automated |
| AC-2 | 27 | 2. **Given** two sends through the same `BridgeTransport`, **When** the scripted native replies carry the sequence ids `msg-sms-0` then `msg-sms-7`, **Then** the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side. | A2 | automated |
| AC-3 | 29 | 3. **Given** a `BridgeTransport` whose scripted `acknowledge` reply is `true`, **When** the app calls `messaging.markRead(message.id)`, **Then** the bridge receives method `acknowledge` with the message id and the receipt completes `true`. | A3 | automated |
| AC-4 | 44 | 1. **Given** a bridge whose `send` raises an `undeliverable` failure naming the recipient, **When** the app sends to that recipient, **Then** the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty. | A4 | automated |
| AC-5 | 46 | 2. **Given** a bridge whose `send` raises an arbitrary failure, **When** the app sends, **Then** the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty. | A5 | automated |
| AC-6 | 61 | 1. **Given** a `BridgeTransport` over a scripted bridge, **When** the harness calls `blockRecipient('+15550001111')`, **Then** the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract. | A6 | automated |
| AC-7 | 63 | 2. **Given** a bridge whose `sent` reply is an ordered list of persisted record maps, **When** the harness calls `sent()`, **Then** the records decode to `Message` values in native order — the native send log observed verbatim. | A7 | automated |
| AC-8 | 78 | 1. **Given** the three platform conformance kits, **When** each kit's contract is compared against the core `MessagingChannelContract`, **Then** all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar. | A8 | automated |
| AC-9 | 80 | 2. **Given** the native plugin sources shipped in each platform package, **When** the channel name and method table are checked against the conformance kit, **Then** the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table. | A9 | automated |
| FR-001 | 95 | - **FR-001**: The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`. | U1 | automated |
| FR-002 | 97 | - **FR-002**: `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim. | U2 | automated |
| FR-003 | 99 | - **FR-003**: A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history. | U3 | automated |
| FR-004 | 101 | - **FR-004**: `BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`. | U4 | automated |
| FR-005 | 103 | - **FR-005**: `BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract. | U5 | automated |
| FR-006 | 105 | - **FR-006**: A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field. | U6 | automated |
| FR-007 | 107 | - **FR-007**: The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`. | U7 | automated |
| FR-008 | 109 | - **FR-008**: The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording. | U8 | automated |

