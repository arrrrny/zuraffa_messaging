# zuraffa_messaging_ios example

Offline runnable example verifying `IosMessagingContract` and
`ZuraffaMessagingIos` with a mocked `MethodChannel` via
`TestDefaultBinaryMessengerBinding`.

## Run

```sh
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --concurrency=2 test/example_verification_test.dart
```

## Coverage Matrix

| Requirement | Barrel | Public Surface | Assertions |
| --- | --- | --- | --- |
| REQ-08 | `zuraffa_messaging_ios.dart` | `IosMessagingContract`, `ZuraffaMessagingIos` | Contract parity with `MessagingChannelContract.shared`, `registerWith()`, mocked send/sent/acknowledge round-trip, `PlatformException` & `MissingPluginException` mapping |
