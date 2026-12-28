---
schema_version: 1
repo: arrrrny/zuraffa_messaging
layout: federated-plugin
primary_package: zuraffa_messaging@8.0.0-dev.58
generated_from_commit: dd3c208
existing_example_status: partial
packages:
  - name: zuraffa_messaging
    path: packages/zuraffa_messaging
    kind: flutter
    example_dir: packages/zuraffa_messaging/example
    entrypoint: packages/zuraffa_messaging/example/lib/main.dart
  - name: zuraffa_messaging_platform_interface
    path: packages/zuraffa_messaging_platform_interface
    kind: dart
    example_dir: packages/zuraffa_messaging_platform_interface/example
    entrypoint: packages/zuraffa_messaging_platform_interface/example/bin/zuraffa_messaging_platform_interface_example.dart
  - name: zuraffa_messaging_android
    path: packages/zuraffa_messaging_android
    kind: flutter
    example_dir: packages/zuraffa_messaging_android/example
    entrypoint: packages/zuraffa_messaging_android/example/lib/main.dart
  - name: zuraffa_messaging_ios
    path: packages/zuraffa_messaging_ios
    kind: flutter
    example_dir: packages/zuraffa_messaging_ios/example
    entrypoint: packages/zuraffa_messaging_ios/example/lib/main.dart
  - name: zuraffa_messaging_macos
    path: packages/zuraffa_messaging_macos
    kind: flutter
    example_dir: packages/zuraffa_messaging_macos/example
    entrypoint: packages/zuraffa_messaging_macos/example/lib/main.dart
total_requirements: 9
---

# Example Plan — zuraffa_messaging

## 1. Package Mission, Ecosystem Role & Repo Rules

- **Mission**: Interface-based messaging for the Zuraffa ecosystem providing pluggable `MessageTransport` implementations behind one channel-routed `MessagingService` facade with send history, read receipts, a `MessagingModule` composition root, bridge transport plumbing, a versioned platform-channel contract with a conformance kit (`testing.dart`), and federated Android/iOS/macOS plugins.
- **Ecosystem role**: Federated Flutter plugin family built on `zuraffa_core` (v8 kernel), `zorphy`, and `zorphy_annotation`. Ships mono-versioned at `8.0.0-dev.58` inside one Dart pub workspace.
- **Package & barrel inventory**:
  - `zuraffa_messaging` (`packages/zuraffa_messaging`) — barrel `zuraffa_messaging.dart` (18 symbols: 12 primary, 6 Zorphy companions under parent `Message`; re-exports `MessagingChannelContract` and `ZuraffaMessagingPlatform` from `zuraffa_messaging_platform_interface`).
  - `zuraffa_messaging_platform_interface` (`packages/zuraffa_messaging_platform_interface`) — **2 barrels**:
    - `zuraffa_messaging_platform_interface.dart` (4 primary symbols).
    - `testing.dart` (2 primary symbols: `FakeZuraffaMessagingPlatform`, `runZuraffaMessagingPlatformConformance`).
  - `zuraffa_messaging_android` (`packages/zuraffa_messaging_android`) — barrel `zuraffa_messaging_android.dart` (2 primary symbols: `AndroidMessagingContract`, `ZuraffaMessagingAndroid`).
  - `zuraffa_messaging_ios` (`packages/zuraffa_messaging_ios`) — barrel `zuraffa_messaging_ios.dart` (2 primary symbols: `IosMessagingContract`, `ZuraffaMessagingIos`).
  - `zuraffa_messaging_macos` (`packages/zuraffa_messaging_macos`) — barrel `zuraffa_messaging_macos.dart` (2 primary symbols: `MacosMessagingContract`, `ZuraffaMessagingMacos`).
  - No CLI executables (`bin/` is empty across all packages). Note: repository has no `AGENTS.md` file at root; fleet rules in `~/.agents/AGENTS.md` apply.
- **Mandatory repo rules** (from `~/.agents/AGENTS.md`):
  - Zorphy/zfa CLI generation rule: never hand-write `$Entity` specs or hand-edit `message.zorphy.dart`.
  - Keep `packages/zuraffa_messaging/example/macos/Flutter/GeneratedPluginRegistrant.swift` tracked cleanly as documented in its example README.
  - Typed `Result<T, AppFailure>` boundaries only; never throw raw transport/bridge exceptions across `MessagingService`.
  - Test concurrency cap: `flutter test --concurrency=2` and `dart test -j 2`.
  - Spelling rule: GitHub owner is `arrrrny` (exactly four `r`s).

## 2. Current Example Audit & Pub.dev Compliance Gap

Only the app-facing package has an example (`packages/zuraffa_messaging/example/`, 2 Dart files, 304 lines). **All 4 sibling packages have NO `example/` directory at all.** No root `example/` directory exists.

| Check | Current State | Required Target | Gap? |
| ----- | ------------- | --------------- | ---- |
| Example directory location | `packages/zuraffa_messaging/example/` exists; **missing completely** in all 4 siblings (`_platform_interface`, `_android`, `_ios`, `_macos`) | Pub.dev-discoverable runnable `example/` inside each publishable package | Yes |
| `example/pubspec.yaml` | Present in `packages/zuraffa_messaging/example/` (`publish_to: 'none'`, `path: ../`, **stale `zuraffa_core: ^8.0.0-dev.51`** vs `8.0.0-dev.58`); missing in all 4 siblings | `publish_to: none` + `path: ../` + aligned `zuraffa_core` constraint | Yes |
| `example/README.md` | Present in `packages/zuraffa_messaging/example/`, cites legacy `MessagingException` (barrel exports `MessagingFailures` and `MessagingBridgeException`); missing in all 4 siblings | Full feature x surface x assertion table + accurate API names + run commands | Yes |
| Entrypoint (`lib/main.dart` or `bin/<pkg>_example.dart`) | `packages/zuraffa_messaging/example/lib/main.dart` (228 lines) has `// ignore: deprecated_member_use` on `flutter/material.dart` (should check migration to `material_ui`); missing in all 4 siblings | Clean self-verifying runnable demo exiting non-zero on failure for every package | Yes |
| Headless verification test (Flutter/plugins) | `packages/zuraffa_messaging/example/test/widget_test.dart` (76 lines, covers 5/12 primary symbols); missing `example/test/example_verification_test.dart` | `example/test/example_verification_test.dart` passing under `flutter test --concurrency=2` | Yes |
| Primary API coverage | 5 / 24 primary symbols covered across all 5 packages (5 / 12 in `zuraffa_messaging`, 0 / 12 across siblings) | 100% (24 / 24) across all packages and barrels including `testing.dart` | Yes |

### Federated Sibling Coverage Status

| Publishable Package | Path | `example_dir` | Current Files | Covered / Primary | Verification Mode |
| ------------------- | ---- | ------------- | ------------- | ----------------- | ----------------- |
| `zuraffa_messaging` | `packages/zuraffa_messaging` | `packages/zuraffa_messaging/example` | `pubspec.yaml`, `README.md`, `lib/main.dart`, `test/widget_test.dart` | 5 / 12 | `flutter test --concurrency=2` |
| `zuraffa_messaging_platform_interface` | `packages/zuraffa_messaging_platform_interface` | `packages/zuraffa_messaging_platform_interface/example` | **Missing directory** | 0 / 6 (4 main + 2 `testing.dart`) | Pure-Dart `dart run` |
| `zuraffa_messaging_android` | `packages/zuraffa_messaging_android` | `packages/zuraffa_messaging_android/example` | **Missing directory** | 0 / 2 | `flutter test --concurrency=2` with `TestDefaultBinaryMessengerBinding` |
| `zuraffa_messaging_ios` | `packages/zuraffa_messaging_ios` | `packages/zuraffa_messaging_ios/example` | **Missing directory** | 0 / 2 | `flutter test --concurrency=2` with `TestDefaultBinaryMessengerBinding` |
| `zuraffa_messaging_macos` | `packages/zuraffa_messaging_macos` | `packages/zuraffa_messaging_macos/example` | **Missing directory** | 0 / 2 | `flutter test --concurrency=2` with `TestDefaultBinaryMessengerBinding` |

### Already Covered vs Missing in `packages/zuraffa_messaging/example`

- **Already covered** (5 primary symbols): `InMemoryTransport`, `OutboundMessage`, `MessageDeliveryState`, `Message`, `MessagingService`.
- **Missing** (7 primary symbols in `zuraffa_messaging`): `MessagingFailures`, `MessageTransport`, `MessagingBridge`, `PlatformMessagingBridge`, `MessagingBridgeException`, `BridgeTransport`, `MessagingModule`.
- **Missing** (12 primary symbols across siblings): all 4 symbols in `zuraffa_messaging_platform_interface.dart`, both symbols in `testing.dart`, plus the 2 symbols each in `_android`, `_ios`, and `_macos`.

## 3. Execution & Verification Harness

```bash
# 1. Resolve, format, analyze & test app-facing example
cd packages/zuraffa_messaging/example
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --concurrency=2 test/widget_test.dart test/example_verification_test.dart

# 2. Run platform interface pure-Dart example offline (incl. testing.dart conformance)
cd ../../zuraffa_messaging_platform_interface/example && dart pub get && dart run

# 3. Run endorsed platform sibling Flutter tests offline
cd ../../zuraffa_messaging_android/example && flutter pub get && flutter test --concurrency=2 test/example_verification_test.dart
cd ../../zuraffa_messaging_ios/example && flutter pub get && flutter test --concurrency=2 test/example_verification_test.dart
cd ../../zuraffa_messaging_macos/example && flutter pub get && flutter test --concurrency=2 test/example_verification_test.dart
```

- **Code generation**: Only needed if modifying `Message` Zorphy spec (`cd packages/zuraffa_messaging && dart run build_runner build --delete-conflicting-outputs`).
- **Exit-code & output contract**: Prints `[PASS] REQ-XX: <title>` for each requirement, `[WORKAROUND arrrrny/zuraffa_messaging#N]` or `[BLOCKED arrrrny/zuraffa_messaging#N]` if an issue was filed, and ends with `ALL CHECKS PASSED` (exit 0). Any unexpected assertion failure exits non-zero.
- **Offline determinism strategy**: Use `InMemoryTransport`, a fake `MessagingBridge` for `BridgeTransport`, `FakeZuraffaMessagingPlatform` + `runZuraffaMessagingPlatformConformance` from `testing.dart`, and `TestDefaultBinaryMessengerBinding` mock handlers for `PlatformMessagingBridge`, `ZuraffaMessagingAndroid`, `ZuraffaMessagingIos`, and `ZuraffaMessagingMacos`. Zero live SMS/push/SMTP gateways or native stores required.

## 4. Exhaustive Requirements Matrix

| ID | Package / Barrel | Feature Area | Public Surface | Core Assertions | Status |
| -- | ---------------- | ------------ | -------------- | --------------- | ------ |
| REQ-01 | `zuraffa_messaging` / `zuraffa_messaging.dart` | Entities, Enum & `Message` Archetype | `Message`, `OutboundMessage`, `MessageDeliveryState` | Wire round-trip, null-clearing `copyWith`, equality, all delivery states | PASS |
| REQ-02 | `zuraffa_messaging` / `zuraffa_messaging.dart` | Transports, Failures & `MessagingService` | `MessageTransport`, `InMemoryTransport`, `MessagingFailures`, `MessagingService` | Register, send per channel, history order, `markRead`, `no_transport` failure | WORKAROUND(#25) |
| REQ-03 | `zuraffa_messaging` / `zuraffa_messaging.dart` | `MessagingModule` Lifecycle | `MessagingModule` | Constructor injection, `start`/`stop` lifecycle | PASS |
| REQ-04 | `zuraffa_messaging` / `zuraffa_messaging.dart` | Bridge Transport Layer | `MessagingBridge`, `PlatformMessagingBridge`, `MessagingBridgeException`, `BridgeTransport` | Fake bridge send/error translation, messenger mock round-trip | PASS |
| REQ-05 | `zuraffa_messaging_platform_interface` / `zuraffa_messaging_platform_interface.dart` | Channel Contract & Failure Mapper | `MessagingChannelContract`, `ZuraffaMessagingPlatform`, `ZuraffaMessagingPlatformFailure`, `ZuraffaMessagingPlatformFailureMapper` | Token verification, versioned contract constants, failure mapping | PASS |
| REQ-06 | `zuraffa_messaging_platform_interface` / `testing.dart` | Conformance Kit | `FakeZuraffaMessagingPlatform`, `runZuraffaMessagingPlatformConformance` | Conformance suite passes cleanly against fake platform | PASS |
| REQ-07 | `zuraffa_messaging_android` / `zuraffa_messaging_android.dart` | Android Adapter Offline | `AndroidMessagingContract`, `ZuraffaMessagingAndroid` | Contract parity with `MessagingChannelContract`, fake messenger round-trip | PASS |
| REQ-08 | `zuraffa_messaging_ios`, `_macos` | iOS & macOS Adapters Offline | `IosMessagingContract`, `ZuraffaMessagingIos`, `MacosMessagingContract`, `ZuraffaMessagingMacos` | Contract parity, registration & fake messenger round-trip | PASS |
| REQ-09 | `zuraffa_messaging` / `example/` | Example Audit Fixes & End-to-End Flow | `packages/zuraffa_messaging/example` | Aligned `zuraffa_core`, updated README, deprecated import note, tests pass | PASS |

### REQ-01: Core Messaging Entities, Enum & `Message` Zorphy Archetype

- **Package & Barrel(s)**: `zuraffa_messaging` — `package:zuraffa_messaging/zuraffa_messaging.dart`
- **Target Example File(s)**: `packages/zuraffa_messaging/example/test/example_verification_test.dart`
- **Public Surface Covered**: `Message`, `OutboundMessage`, `MessageDeliveryState` (plus 6 generated Zorphy companions under `Message`)
- **Scenario to Implement**: Construct `OutboundMessage` with populated and optional metadata fields, construct `Message` across every `MessageDeliveryState` value, round-trip `Message` through `toWire()`/`fromWire()`, and exercise `copyWith` clearing nullable fields.
- **Assertions Required**:
  - `Message` round-trips losslessly through `toWire()`/`fromWire()` with equality intact.
  - `copyWith` clears nullable fields cleanly.
  - All `MessageDeliveryState.values` are exercised.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Check corrupt wire maps return typed boundary errors instead of throwing `TypeError`.

### REQ-02: `MessageTransport`, `InMemoryTransport`, `MessagingFailures` & `MessagingService`

- **Package & Barrel(s)**: `zuraffa_messaging` — `package:zuraffa_messaging/zuraffa_messaging.dart`
- **Target Example File(s)**: `packages/zuraffa_messaging/example/lib/main.dart`, `packages/zuraffa_messaging/example/test/example_verification_test.dart`
- **Public Surface Covered**: `MessageTransport`, `InMemoryTransport`, `MessagingFailures`, `MessagingService`
- **Scenario to Implement**: Register `InMemoryTransport('sms')` and `InMemoryTransport('push')` plus a custom failing `MessageTransport` on `MessagingService`; send messages, verify `history(context)` preserves send order, mark a message read (and verify unknown id returns `false`), and send to unregistered `'email'` to assert `MessagingFailures` `no_transport` failure.
- **Assertions Required**:
  - Registered channels deliver and append to `history` in exact send order.
  - `markRead` transitions existing message to read and returns `false` on unknown id.
  - Missing channel returns `Err(AppFailure)` matching `MessagingFailures` factory code.
  - Custom `MessageTransport` failures map safely to `Err(AppFailure)`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify existing README reference to `MessagingException` is stale (`MessagingFailures` produces `AppFailure`).
  - Verify cancelled `ZfaContext` yields typed cancellation failure.

### REQ-03: `MessagingModule` Composition & Lifecycle

- **Package & Barrel(s)**: `zuraffa_messaging` — `package:zuraffa_messaging/zuraffa_messaging.dart`
- **Target Example File(s)**: `packages/zuraffa_messaging/example/test/example_verification_test.dart`
- **Public Surface Covered**: `MessagingModule`
- **Scenario to Implement**: Construct `MessagingModule` with injected transports, run `start(context)`, send and read history via the module's service, and call `stop()`.
- **Assertions Required**:
  - `MessagingModule.start(context)` returns `Ok` and wires injected transports without global state.
  - `stop()` completes cleanly and is idempotent.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Check whether `MessagingModule` handles empty transport lists cleanly.

### REQ-04: Bridge Transport Layer

- **Package & Barrel(s)**: `zuraffa_messaging` — `package:zuraffa_messaging/zuraffa_messaging.dart`
- **Target Example File(s)**: `packages/zuraffa_messaging/example/test/example_verification_test.dart`
- **Public Surface Covered**: `MessagingBridge`, `PlatformMessagingBridge`, `MessagingBridgeException`, `BridgeTransport`
- **Scenario to Implement**: Implement an in-memory fake `MessagingBridge`, wrap it in `BridgeTransport`, route sends through `MessagingService`, trigger `MessagingBridgeException` to assert typed `AppFailure` conversion, and exercise `PlatformMessagingBridge` over a mocked `TestDefaultBinaryMessengerBinding` handler.
- **Assertions Required**:
  - `BridgeTransport` delegates send/history/markRead through `MessagingBridge`.
  - `MessagingBridgeException` is caught and returned as `Err(AppFailure)` (never leaked raw).
  - `PlatformMessagingBridge` invokes expected channel methods and handles `PlatformException`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `PlatformMessagingBridge` does not leak raw `MissingPluginException` when no native handler is attached.

### REQ-05: `zuraffa_messaging_platform_interface` Contract & Failure Mapping

- **Package & Barrel(s)**: `zuraffa_messaging_platform_interface` — `package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart`
- **Target Example File(s)**: `packages/zuraffa_messaging_platform_interface/example/bin/zuraffa_messaging_platform_interface_example.dart`, `packages/zuraffa_messaging_platform_interface/example/pubspec.yaml`, `packages/zuraffa_messaging_platform_interface/example/README.md`
- **Public Surface Covered**: `MessagingChannelContract`, `ZuraffaMessagingPlatform`, `ZuraffaMessagingPlatformFailure`, `ZuraffaMessagingPlatformFailureMapper`
- **Scenario to Implement**: Inspect `MessagingChannelContract` constants/methods (and verify re-export parity with `zuraffa_messaging.dart`), check `ZuraffaMessagingPlatform` token verification, construct `ZuraffaMessagingPlatformFailure` cases, and map every code through `ZuraffaMessagingPlatformFailureMapper`.
- **Assertions Required**:
  - `MessagingChannelContract` exposes non-empty versioned channel/method names identical to the re-export in `zuraffa_messaging`.
  - `ZuraffaMessagingPlatformFailureMapper` maps every known failure code (plus an unknown fallback) to typed `AppFailure`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify unknown failure codes preserve the diagnostic message when mapped.

### REQ-06: Platform Interface Conformance Kit (`testing.dart`)

- **Package & Barrel(s)**: `zuraffa_messaging_platform_interface` — `package:zuraffa_messaging_platform_interface/testing.dart`
- **Target Example File(s)**: `packages/zuraffa_messaging_platform_interface/example/bin/zuraffa_messaging_platform_interface_example.dart`
- **Public Surface Covered**: `FakeZuraffaMessagingPlatform`, `runZuraffaMessagingPlatformConformance`
- **Scenario to Implement**: Instantiate `FakeZuraffaMessagingPlatform` from `package:zuraffa_messaging_platform_interface/testing.dart` and execute `runZuraffaMessagingPlatformConformance` against it (and verify it reports failure when given a intentionally broken stub).
- **Assertions Required**:
  - `runZuraffaMessagingPlatformConformance` passes cleanly on `FakeZuraffaMessagingPlatform` in pure Dart.
  - Conformance runner accurately detects contract violations.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `testing.dart` has zero `flutter` runtime dependencies so pure-Dart CLI consumers run it without Flutter.

### REQ-07: `zuraffa_messaging_android` Adapter Offline Verification

- **Package & Barrel(s)**: `zuraffa_messaging_android` — `package:zuraffa_messaging_android/zuraffa_messaging_android.dart`
- **Target Example File(s)**: `packages/zuraffa_messaging_android/example/lib/main.dart`, `packages/zuraffa_messaging_android/example/test/example_verification_test.dart`, `packages/zuraffa_messaging_android/example/pubspec.yaml`, `packages/zuraffa_messaging_android/example/README.md`
- **Public Surface Covered**: `AndroidMessagingContract`, `ZuraffaMessagingAndroid`
- **Scenario to Implement**: Assert `AndroidMessagingContract` aligns with `MessagingChannelContract`; mock the Android `MethodChannel` with `TestDefaultBinaryMessengerBinding`, register `ZuraffaMessagingAndroid`, verify `ZuraffaMessagingPlatform.instance`, and run offline send/history/markRead + error round-trips.
- **Assertions Required**:
  - `AndroidMessagingContract` matches `MessagingChannelContract` channel/method/version constants with zero drift.
  - `ZuraffaMessagingAndroid` registers and completes mocked channel calls returning typed `Result` values.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Check for method-name or version-number drift between `AndroidMessagingContract` and `MessagingChannelContract`.

### REQ-08: `zuraffa_messaging_ios` & `zuraffa_messaging_macos` Adapters Offline

- **Package & Barrel(s)**: `zuraffa_messaging_ios`, `zuraffa_messaging_macos` — `zuraffa_messaging_ios.dart`, `zuraffa_messaging_macos.dart`
- **Target Example File(s)**:
  - `packages/zuraffa_messaging_ios/example/lib/main.dart`, `packages/zuraffa_messaging_ios/example/test/example_verification_test.dart`, `packages/zuraffa_messaging_ios/example/pubspec.yaml`, `packages/zuraffa_messaging_ios/example/README.md`
  - `packages/zuraffa_messaging_macos/example/lib/main.dart`, `packages/zuraffa_messaging_macos/example/test/example_verification_test.dart`, `packages/zuraffa_messaging_macos/example/pubspec.yaml`, `packages/zuraffa_messaging_macos/example/README.md`
- **Public Surface Covered**: `IosMessagingContract`, `ZuraffaMessagingIos`, `MacosMessagingContract`, `ZuraffaMessagingMacos`
- **Scenario to Implement**: Assert both `IosMessagingContract` and `MacosMessagingContract` match `MessagingChannelContract`; under `TestDefaultBinaryMessengerBinding`, register `ZuraffaMessagingIos` and `ZuraffaMessagingMacos`, run offline send/history/markRead + error round-trips, and clean up handlers.
- **Assertions Required**:
  - Both contracts match `MessagingChannelContract` identically.
  - Both platform implementations register cleanly and translate `PlatformException` into typed `AppFailure`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `ZuraffaMessagingIos` and `ZuraffaMessagingMacos` casing matches barrel exports (`Ios`/`Macos`, not `IOS`/`MacOS`).

### REQ-09: Example App Audit Fixes & End-to-End Verification

- **Package & Barrel(s)**: `zuraffa_messaging` — `packages/zuraffa_messaging/example` (plus new `example/` packages for all 4 siblings)
- **Target Example File(s)**: `packages/zuraffa_messaging/example/pubspec.yaml`, `packages/zuraffa_messaging/example/README.md`, `packages/zuraffa_messaging/example/lib/main.dart`, `packages/zuraffa_messaging/example/test/example_verification_test.dart`
- **Public Surface Covered**: Full `ZuraffaMessagingExampleApp` UI flow + pub.dev metadata across all 5 packages
- **Scenario to Implement**: Align stale `zuraffa_core: ^8.0.0-dev.51` in `packages/zuraffa_messaging/example/pubspec.yaml`; update `packages/zuraffa_messaging/example/README.md` to replace legacy `MessagingException` with `MessagingFailures` / `AppFailure`; flag and evaluate removing `// ignore: deprecated_member_use` on `flutter/material.dart` in `lib/main.dart`; run `flutter test --concurrency=2` across app-facing and sibling example tests.
- **Assertions Required**:
  - All 5 publishable packages have valid `example/pubspec.yaml` (`publish_to: none`, `path: ../`) and `example/README.md`.
  - Verification runner prints `[PASS] REQ-01` through `[PASS] REQ-09` and ends with `ALL CHECKS PASSED`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Confirm `packages/zuraffa_messaging/example/macos/Flutter/GeneratedPluginRegistrant.swift` does not churn unexpectedly after `flutter pub get`.

## 5. Public API Coverage Accounting

| Package | Barrel | Total Symbols | Primary Symbols | Zorphy Companions (Parents) | Covered by REQs | Unaccounted |
| ------- | ------ | ------------- | --------------- | --------------------------- | --------------- | ----------- |
| `zuraffa_messaging` | `zuraffa_messaging.dart` | 18 (+2 re-exports) | 12 | 6 (1: `Message`) | `REQ-01..REQ-04`, `REQ-09` | `0` |
| `zuraffa_messaging_platform_interface` | `zuraffa_messaging_platform_interface.dart` | 4 | 4 | 0 (0) | `REQ-05` | `0` |
| `zuraffa_messaging_platform_interface` | `testing.dart` | 2 | 2 | 0 (0) | `REQ-06` | `0` |
| `zuraffa_messaging_android` | `zuraffa_messaging_android.dart` | 2 | 2 | 0 (0) | `REQ-07` | `0` |
| `zuraffa_messaging_ios` | `zuraffa_messaging_ios.dart` | 2 | 2 | 0 (0) | `REQ-08` | `0` |
| `zuraffa_messaging_macos` | `zuraffa_messaging_macos.dart` | 2 | 2 | 0 (0) | `REQ-08` | `0` |

## 6. Gap & Workaround Log

Appended in real time by `package-example-build` whenever a real package or ecosystem misfire is discovered and filed via `/oracle-create-issue`.

| Req ID | Owning Repo | Misfire Summary | Issue (`/oracle-create-issue`) | Workaround / Status |
| ------ | ----------- | --------------- | ------------------------------ | ------------------- |
| REQ-02 | `arrrrny/zuraffa_messaging` | `MessagingService.send` and `markRead` omit `context.abortFailure` guard (unlike `register`, `channels`, `history`), so cancelled `ZfaContext` still delivers and records history. | https://github.com/arrrrny/zuraffa_messaging/issues/25 | `WORKAROUND(#25)` — guarded in `packages/zuraffa_messaging/example/test/example_verification_test.dart`, tracked in `.workarounds/messaging-send-markread-ignore-cancelled-context/workaround.md` |
