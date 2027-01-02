## 8.0.0-dev.72 - 2026-12-30

Release 8.0.0-dev.72: core/codegen 8.0.0-dev.72, zorphy 3.11.8, zuraffa_ci 1.5.13, mutation_test 2.0.11, mutation_gate 0.20.2

### Fixed
- Replace the bare `catch` in `BridgeTransport._invoke` (bridge_transport.dart:115) with a typed `on Exception` catch, so non-Exception `Error`s propagate instead of being normalized into a generic `AppFailure`.

## 8.0.0-dev.70 - 2026-12-28

Mono-version alignment to 8.0.0-dev.70 (zuraffa_core ^8.0.0-dev.70, zorphy 3.11.7, zuraffa_ci 1.5.12, mutation_gate 0.20.1, mutation_test 2.0.9).

## 8.0.0-dev.58 - 2026-12-21

### Changed
- Mono-version alignment to 8.0.0-dev.58: fleet deps and the mutation toolchain floors move together.

# Changelog

## 8.0.0-dev.37

- Align onto `zuraffa_core` 8.0.0-dev.37 and Zorphy 3.8.2; drop the emergency
  `zorphy_annotation` 3.6.2 override and `<3.7.0` upper bound, and regenerate
  the `Message` Zorphy part against `zorphy` 3.8.2.

## 0.1.0

- Initial release: channel-routed `MessagingService`, the
  `MessageTransport` port, `InMemoryTransport`, the `Message` entity
  with its seven-state delivery vocabulary, typed
  `MessagingException`s, the `MessagingBridge`/`BridgeTransport`
  platform seam, and the shared `MessagingChannelContract`.
