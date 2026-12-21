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
