# zuraffa_messaging_android example

Offline runnable example verifying `AndroidMessagingContract` and
`ZuraffaMessagingAndroid` with a mocked `MethodChannel` via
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
| REQ-07 | `zuraffa_messaging_android.dart` | `AndroidMessagingContract`, `ZuraffaMessagingAndroid` | Contract parity with `MessagingChannelContract.shared`, `registerWith()`, mocked send/sent/acknowledge round-trip, `PlatformException` & `MissingPluginException` mapping |
