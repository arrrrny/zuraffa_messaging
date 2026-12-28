# zuraffa_messaging example

A fully working messaging demo on **android, ios and macos**: register
transports, send per channel, read the sent history, acknowledge with
`markRead`, compose via `MessagingModule`, and bridge across the federated
platform contract (`zuraffa_messaging_platform_interface`,
`zuraffa_messaging_android`, `zuraffa_messaging_ios`,
`zuraffa_messaging_macos`).

## Run & Verify

```sh
# App-facing example (wires all 4 local federated siblings via path overrides)
cd packages/zuraffa_messaging/example
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --concurrency=2 test/widget_test.dart test/example_verification_test.dart
flutter run            # optional: pick an android / ios / macos device

# Pure-Dart platform interface + testing.dart conformance kit
cd ../../zuraffa_messaging_platform_interface/example
dart pub get && dart analyze --fatal-infos && dart run --enable-asserts

# Federated platform adapters (offline via TestDefaultBinaryMessengerBinding)
cd ../../zuraffa_messaging_android/example && flutter pub get && flutter analyze --fatal-infos && flutter test --concurrency=2 test/example_verification_test.dart
cd ../../zuraffa_messaging_ios/example && flutter pub get && flutter analyze --fatal-infos && flutter test --concurrency=2 test/example_verification_test.dart
cd ../../zuraffa_messaging_macos/example && flutter pub get && flutter analyze --fatal-infos && flutter test --concurrency=2 test/example_verification_test.dart
```

`macos/Flutter/GeneratedPluginRegistrant.swift` is tracked on purpose: it is
the resolved registration of the macOS adapter (`zuraffa_messaging_macos`)
that the app-facing package endorses.

## Interactive App Operations

| Operation | Where in the app |
| --- | --- |
| `MessagingService.register` | two in-memory transports (`sms`, `push`) are registered at startup — the Transports card shows the live channels |
| `MessagingService.send` | the compose card (channel picker includes `email` with no transport, to exercise `MessagingFailures.noTransport`) |
| `MessagingService.markRead` | the per-message button in the sent-history feed |
| `MessagingService.history` | the sent-history feed (send order, delivery state) |
| `MessagingFailures` / `AppFailure` | surfaced verbatim in the error banner (`no_transport`) |

## Feature × Public Surface × Assertion Matrix

| Req | Package / Barrel | Public Surface | Assertions |
| --- | --- | --- | --- |
| REQ-01 | `zuraffa_messaging` / `zuraffa_messaging.dart` | `Message`, `OutboundMessage`, `MessageDeliveryState` | Defaults, all 7 delivery states, lossless `toWire`/`fromWire`, `copyWith`, corrupt wire & strict-mode `BoundaryErr` |
| REQ-02 | `zuraffa_messaging` / `zuraffa_messaging.dart` | `MessageTransport`, `InMemoryTransport`, `MessagingFailures`, `MessagingService` | Register, send order, `markRead` (valid & unknown id), `no_transport` & custom failure mapping, `MessagingFailures.platform` factories (cancelled `ZfaContext` probe tracked in #25) |
| REQ-03 | `zuraffa_messaging` / `zuraffa_messaging.dart` | `MessagingModule` | Descriptor registration, `start(context)`, send/history via owned service, idempotent `stop()`, empty transport list |
| REQ-04 | `zuraffa_messaging` / `zuraffa_messaging.dart` | `MessagingBridge`, `PlatformMessagingBridge`, `MessagingBridgeException`, `BridgeTransport` | Fake bridge send/ack/block/sentLogs/reset, `MessagingBridgeException` → `AppFailure`, mocked `MethodChannel` round-trip, `MissingPluginException` wrapping |
| REQ-05 | `zuraffa_messaging_platform_interface` / `zuraffa_messaging_platform_interface.dart` | `MessagingChannelContract`, `ZuraffaMessagingPlatform`, `ZuraffaMessagingPlatformFailure`, `ZuraffaMessagingPlatformFailureMapper` | Versioned contract constants, unimplemented error, token verification rejecting impostors, failure mapping preserving diagnostic message/cause/stack |
| REQ-06 | `zuraffa_messaging_platform_interface` / `testing.dart` | `FakeZuraffaMessagingPlatform`, `runZuraffaMessagingPlatformConformance` | Invocation recording, scripted replies, idempotent `dispose()` conformance check, assertion rejecting undeclared probe methods |
| REQ-07 | `zuraffa_messaging_android` / `zuraffa_messaging_android.dart` | `AndroidMessagingContract`, `ZuraffaMessagingAndroid` | Contract parity, `registerWith()`, mocked send/sent/acknowledge round-trip, `PlatformException` & `MissingPluginException` mapping |
| REQ-08 | `zuraffa_messaging_ios`, `zuraffa_messaging_macos` | `IosMessagingContract`, `ZuraffaMessagingIos`, `MacosMessagingContract`, `ZuraffaMessagingMacos` | Contract parity, `registerWith()`, mocked round-trips, `PlatformException` & `MissingPluginException` mapping |
| REQ-09 | `zuraffa_messaging` / `example/` | `ZuraffaMessagingExampleApp` | Aligned `zuraffa_core: ^8.0.0-dev.58`, local sibling `path:` overrides, updated README, end-to-end UI flow |

## Known Gaps & Workarounds

- **[arrrrny/zuraffa_messaging#25](https://github.com/arrrrny/zuraffa_messaging/issues/25)** (`REQ-02`, WORKAROUND): `MessagingService.send` and `MessagingService.markRead` do not check `context.abortFailure` before executing side effects (unlike `register`, `channels`, and `history`). Guarded in `test/example_verification_test.dart` and tracked in `.workarounds/messaging-send-markread-ignore-cancelled-context/workaround.md`.
- **`package:flutter/material.dart` deprecation (Flutter 3.47+)**: `lib/main.dart`, `test/widget_test.dart`, and `test/example_verification_test.dart` keep `// ignore: deprecated_member_use` on `package:flutter/material.dart` until the repository migrates to `package:material_ui/material_ui.dart`.

This example follows the general zuraffa plugin-example contract —
`~/Developer/zuraffa/templates/plugin-example/TEMPLATE.md`.
