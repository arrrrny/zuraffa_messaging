# Feature Specification: platform-transports — android, ios, and macos platform packages for the messaging port

**Template Version**: `zuraffa-1.0`

**Feature Branch**: `002-platform-transports`

**Created**: 2026-09-09

**Status**: Draft

**Input**: User description: "Implement android, macos, ios platform packages for zuraffa_messaging — each platform ships a native messaging-store plugin behind one versioned platform-channel contract, and the core package gains a pure-Dart bridge seam so the facade reaches native stores without leaving the datasource pattern."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - A send through the platform bridge (Priority: P1)

A host app injects a `MessagingBridge` (the host-side adapter over the real platform channel) into a `BridgeTransport` registered on `MessagingService`; `send` marshals the outbound message across the bridge, the native store persists it with the deterministic `msg-<channel>-<n>` id grammar, and the decoded `Message` flows back through the facade exactly as the in-memory adapter's does.

**Why this priority**: the bridge send path is the reason the platform packages exist; every other platform behavior hangs off it.

**Independent Test**: Can be fully tested by driving a `BridgeTransport` with a scripted pure-Dart bridge stub replaying the committed native response script — asserting the invoked method name, the argument map, the decoded `Message` (id grammar, verbatim fields, `sent` state, stamped `sentAt`), and facade-level history entry. Delivers: the native send contract.

**Acceptance Scenarios**:

1. **Given** a `BridgeTransport` for channel `sms` over a bridge whose scripted `send` reply is a persisted record map, **When** the app sends an `OutboundMessage` through `MessagingService`, **Then** the bridge receives method `send` with the arguments carrying the channel plus sender, recipient, subject, body, and metadata, and the returned `Message` decodes the record verbatim — id `msg-sms-0`, `sent` state, stamped `sentAt` — and enters the facade history.
   **Type**: acceptance
2. **Given** two sends through the same `BridgeTransport`, **When** the scripted native replies carry the sequence ids `msg-sms-0` then `msg-sms-7`, **Then** the decoded messages preserve the native ids verbatim — the id grammar is owned by the native store, never recomputed Dart-side.
   **Type**: acceptance
3. **Given** a `BridgeTransport` whose scripted `acknowledge` reply is `true`, **When** the app calls `messaging.markRead(message.id)`, **Then** the bridge receives method `acknowledge` with the message id and the receipt completes `true`.
   **Type**: acceptance

---

### User Story 2 - Typed failure mapping across the bridge (Priority: P1)

Native undeliverability crosses the bridge as a typed failure: a bridge error with code `undeliverable` surfaces as `MessagingException.undeliverable` with the recipient verbatim, and any other bridge failure propagates verbatim — never wrapped, swallowed, or converted. Failed sends never enter the history.

**Why this priority**: the facade's typed-error contract (spec 001 FR-005) must hold unchanged when the transport is native, or apps would need per-transport error handling.

**Independent Test**: Can be fully tested by scripting the bridge stub to raise an `undeliverable` failure and an arbitrary failure and asserting the typed mapping and verbatim propagation plus the untouched history. Delivers: the native error contract.

**Acceptance Scenarios**:

1. **Given** a bridge whose `send` raises an `undeliverable` failure naming the recipient, **When** the app sends to that recipient, **Then** the typed `MessagingException` with code `undeliverable` reaches the caller with the recipient verbatim, and the history stays empty.
   **Type**: acceptance
2. **Given** a bridge whose `send` raises an arbitrary failure, **When** the app sends, **Then** the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty.
   **Type**: acceptance

---

### User Story 3 - The native scripting surface (Priority: P2)

The bridge exposes the native store's scripting surface — `blockRecipient`, `sent`, and `reset` — so tests and dev harnesses script blocked recipients, observe the native send log, and reset the store, mirroring the pure-Dart adapter's developer experience.

**Why this priority**: without the scripting surface every platform behavior needs a hand-rolled native fixture; with it the committed scenario scripts replay identically per platform.

**Independent Test**: Can be fully tested by driving `blockRecipient` and `sent` through the bridge stub and asserting the invoked method names, argument maps, and decoded results, including the send log's order and record shape. Delivers: the platform dev harness contract.

**Acceptance Scenarios**:

1. **Given** a `BridgeTransport` over a scripted bridge, **When** the harness calls `blockRecipient('+15550001111')`, **Then** the bridge receives method `blockRecipient` with the recipient argument, and a subsequent scripted send to that recipient behaves per the native store's blocked contract.
   **Type**: acceptance
2. **Given** a bridge whose `sent` reply is an ordered list of persisted record maps, **When** the harness calls `sent()`, **Then** the records decode to `Message` values in native order — the native send log observed verbatim.
   **Type**: acceptance

---

### User Story 4 - The platform packages pin the same contract (Priority: P2)

The `zuraffa_messaging_android`, `zuraffa_messaging_ios`, and `zuraffa_messaging_macos` packages each ship the native messaging-store plugin (Kotlin on Android, Swift on Apple platforms) implementing one versioned channel contract — the same method table, argument keys, record shape, error codes, and id grammar — plus a pure-Dart conformance kit pinning that contract per platform so host apps can diff-check their wired channel against the declared surface.

**Why this priority**: three implementations of one contract is the product; per-platform drift is the failure mode the conformance kits exist to catch.

**Independent Test**: Can be fully tested by reading each platform package's conformance kit and asserting the declared platform identifier, channel name, method table, error codes, record fields, and id grammar all match the core contract constants verbatim. Delivers: three platform packages pinned to one contract.

**Acceptance Scenarios**:

1. **Given** the three platform conformance kits, **When** each kit's contract is compared against the core `MessagingChannelContract`, **Then** all three declare platform identifiers `android`, `ios`, and `macos`, the same channel name, the same method table (`send`, `acknowledge`, `blockRecipient`, `sent`, `reset`), the same error code set (`undeliverable`), the same record fields, and the same `msg-<channel>-<n>` id grammar.
   **Type**: acceptance
2. **Given** the native plugin sources shipped in each platform package, **When** the channel name and method table are checked against the conformance kit, **Then** the Kotlin source (android) and Swift sources (ios, macos) implement exactly the declared channel name and method table.
   **Type**: acceptance

---

### Edge Cases

- What happens when the bridge returns a record that does not decode (missing id, unknown state string)? The transport raises the typed `MessagingException` with code `invalid_platform_response` naming the field — a malformed native reply is a typed failure, never a silent default.
- What happens when `metadata` is empty? It crosses the bridge as an empty map — the argument map always carries the key.
- What happens when the native store has never seen the channel? Its sequence starts at `msg-<channel>-0` — the grammar is per store per channel.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The core package MUST expose `MessagingBridge` — the pure-Dart seam (`invoke(method, arguments) -> Object?`) a Flutter host implements over the real platform channel — plus `MessagingBridgeException` carrying the native failure `code` and `message`.
            traces: MessagingBridge
- **FR-002**: `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.
            traces: BridgeTransport.send, Message
- **FR-003**: A bridge failure with code `undeliverable` MUST surface as `MessagingException.undeliverable` with the recipient verbatim; any other failure MUST propagate verbatim; failed sends MUST NOT enter the facade history.
            traces: BridgeTransport.send
- **FR-004**: `BridgeTransport.acknowledge` MUST invoke method `acknowledge` with the message id and complete with the native verdict; a non-bool reply MUST raise the typed `MessagingException` with code `invalid_platform_response`.
            traces: BridgeTransport.acknowledge
- **FR-005**: `BridgeTransport` MUST expose the scripting surface — `blockRecipient(recipient)` invoking method `blockRecipient`, `sent()` invoking method `sent` and decoding the ordered record list, and `reset()` invoking method `reset` — mirroring the pure-Dart adapter's harness contract.
            traces: BridgeTransport.blockRecipient, BridgeTransport.sentLogs, BridgeTransport.reset
- **FR-006**: A reply record that cannot decode — missing id, missing `sentAt`, or a delivery-state string outside the seven-state vocabulary — MUST raise the typed `MessagingException` with code `invalid_platform_response` naming the offending field.
            traces: BridgeTransport.send, Message
- **FR-007**: The channel contract MUST be declared once in the core (`MessagingChannelContract`: channel name `plugins.zuraffa.dev/messaging`, method table, error codes, record fields, id grammar, contract version) and each platform package's conformance kit MUST expose it pinned to its platform identifier — `android`, `ios`, `macos`.
            traces: MessagingBridge
- **FR-008**: The platform packages MUST ship the native plugin implementations — Kotlin `ZuraffaMessagingPlugin` (android, SharedPreferences-backed store) and Swift `ZuraffaMessagingPlugin` (ios and macos, UserDefaults-backed stores) — implementing the declared channel name and method table with the deterministic per-channel `msg-<channel>-<n>` id sequence, `undeliverable` on blocked recipients, and acknowledgment recording.
            traces: MessagingBridge

## Layer Contracts

**Domain**:
- `MessagingBridge`: `invoke(String, Object?) -> Object?`

**Data**:
- `BridgeTransport`: `send(OutboundMessage) -> Message`, `acknowledge(String) -> bool`, `blockRecipient(String) -> void`, `sentLogs() -> List<Message>`, `reset() -> void`

### Key Entities

| Entity | Fields | Purpose |
| -- | -- | -- |
| Message | `id: String`, `senderId: String`, `recipientId: String`, `subject: String`, `body: String`, `sentAt: int`, `state: MessageDeliveryState` | The persisted delivery record decoded from the native reply |

## External Dependencies & Contracts

| Dependency | Type | Contract | Mock Priority |
| -- | -- | -- | -- |
| SharedPreferences | storage | `get(String) -> Object?`, `set(String, Object?) -> void` | native-real |
| UserDefaults | storage | `objectForKey(String) -> Object?`, `setObjectForKey(String, Object?) -> void` | native-real |

## Lanes *(include when the feature splits engine vs. skin)*

```yaml
Lanes:
  - lane: CORE
    behaviors: [A1-A9, U1-U8, contract:A1 (MessagingBridge.invoke takes a method name and arguments and returns the platform reply — the host-side bridge seam contract), contract:A2 (BridgeTransport.send takes an OutboundMessage and returns the decoded Message — the native send contract), contract:A3 (BridgeTransport.acknowledge takes a message id and returns the native verdict — the native receipt contract), contract:A4 (BridgeTransport.blockRecipient takes a recipient and returns void — the native scripting contract), contract:A5 (BridgeTransport.sentLogs returns the ordered native send log — the native observation contract), contract:A6 (BridgeTransport.reset clears the native store — the harness reset contract)]
    flutter_allowed: false
```

## Success Criteria *(mandatory)*

- **SC-001**: Every FR-001..FR-007 behavior is pinned by an automated pure-Dart test driven by the repo's TDD cycle, and the full suite passes.
- **SC-002**: The three platform packages exist with native sources, packaging glue, and conformance kits whose contracts match the core declaration verbatim.
- **SC-003**: `MessagingService` + `BridgeTransport` + the scripted bridge replays the committed scenario scripts for all three platforms with zero Flutter dependencies in the package itself.

## Assumptions

- No Flutter SDK is available in this environment: the packages stay pure Dart, the host-side `MessagingBridge` adapter over `MethodChannel` lives in the consuming Flutter app (documented in each platform package's README), and the native sources ship as the plugin implementations to embed.
- The native stores mirror `InMemoryTransport` semantics (blocked-recipient scripting, ordered send log, acknowledgment recording) so spec 001's facade contract holds unchanged over native transports.
- The channel contract is versioned (`contractVersion`); wire drift is a breaking change requiring a major contract bump, not a silent remap.
