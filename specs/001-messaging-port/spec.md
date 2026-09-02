# Feature Specification: messaging-port — the channel-routed messaging suite

**Feature Branch**: `001-messaging-port`
**Created**: 2026-09-02
**Status**: Approved (brownfield: the port shipped with `9be59e3` carrying a
partial suite and an init-only baseline; this feature brings the remaining
behavioral surface fully under the TDD discipline)

## Summary

`zuraffa_messaging` is the interface-based messaging half of the Zuraffa
ecosystem: any messaging backend (SMS gateway, push service, SMTP, chat
webhook) implements `MessageTransport` behind one channel-routed facade —
apps send through `MessagingService.send` with a channel name, transports
stay swappable per channel, and the pure-Dart `InMemoryTransport` serves as
the test/dev adapter. The package shipped with 9 tests covering send,
blocking, channel routing, last-wins replacement, history order, basic
receipts, and GetIt wiring. The remaining behavioral surface — outbound
defaults, the deterministic id sequence, full field mapping, verbatim error
surfacing, unmodifiable history/channels semantics, prefix-based receipt
routing (including across transport replacement), singleton identity, the
delivery-state vocabulary, and entity round-trips — is untested. This
feature writes the complete gap suite — per the repo's TDD workflow — so
the messaging contract is pinned before any real transport adapter evolves
against it.

## Requirements

- **FR-001**: `OutboundMessage` MUST be const-constructible with safe
  defaults — `subject` defaults to the empty string and `metadata` to an
  empty map — so minimal send sites need only sender, recipient, and body.
- **FR-002**: `InMemoryTransport.send` MUST persist a `Message` whose id
  follows the deterministic per-instance sequence
  `msg-<channel>-<n>` (n counting from 0 in send order), whose
  sender/recipient/subject/body carry verbatim from the outbound message,
  whose `state` is `sent`, and whose `sentAt` is stamped; a blocked
  recipient raises the typed `MessagingException.undeliverable` and records
  nothing.
- **FR-003**: `InMemoryTransport.acknowledge` MUST record every
  acknowledged id and report `true` — the pure-Dart adapter always applies
  receipts (best-effort recorder semantics).
- **FR-004**: `MessagingService` MUST route sends per channel through a
  last-wins transport map: a later registration for the same channel
  replaces the earlier one, and sending on an unregistered channel raises
  the typed `MessagingException.noTransport`. *(Basic routing, replacement,
  and the typed error are already pinned by the shipped suite — this
  feature's additive scope covers the semantics below.)*
- **FR-005**: Transport failures MUST surface verbatim through
  `MessagingService.send` — the typed `MessagingException` reaches the
  caller unmodified, and any transport-thrown exception is never wrapped,
  swallowed, or converted; failed sends MUST NOT enter the history.
- **FR-006**: `MessagingService.history` MUST be the send-ordered record of
  successful sends exposed as an unmodifiable snapshot;
  `MessagingService.channels` MUST be an unmodifiable snapshot of the
  current registration keys (stable under last-wins replacement, and
  earlier-obtained snapshots do not observe later registrations).
- **FR-007**: `MessagingService.markRead` MUST route receipts by the
  `msg-<channel>-` id prefix to the transport CURRENTLY registered for
  that channel — so a replacement transport acknowledges its predecessor's
  ids; a history id whose prefix matches no registered channel returns
  `false`, as does an unknown id.
- **FR-008**: The composition root `registerMessagingDependencies` MUST
  register `MessagingService` on the provided `GetIt` as a lazy singleton —
  repeated resolution yields the identical instance.
- **FR-009**: Entity contracts: `MessageDeliveryState` MUST expose exactly
  the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`,
  `read`, `failed`, `cancelled`); `Message` MUST round-trip
  `toJson` → `fromJson` preserving every field; `copyWith` MUST replace
  only the given fields; equality MUST be field-based.

## Out of scope (v1)

- Real transport adapters (HTTP gateways, push services) — transports are
  the plug-in seam; their transports live outside this package.
- Prefix-ambiguous channel names — `markRead`'s prefix router matches the
  first registered channel whose `msg-<channel>-` prefix fits; channel
  names where one is a prefix of another plus a dash separator are not
  pinned by v1 (flagged for a future spec if needed).
- Message metadata transport — `OutboundMessage.metadata` is
  transport-internal input; it does not surface on the persisted `Message`.
- Delivery retry/receipt lifecycle beyond `acknowledge` — the delivery
  state vocabulary exists (FR-009) but state transitions are transport-owned.
