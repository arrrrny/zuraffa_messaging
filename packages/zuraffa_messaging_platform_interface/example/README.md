# zuraffa_messaging_platform_interface example

Pure-Dart runnable example exercising every public symbol across both barrels of
`zuraffa_messaging_platform_interface`:

- `package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart`
- `package:zuraffa_messaging_platform_interface/testing.dart`

## Run

```sh
dart pub get
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
dart run --enable-asserts
```

## Coverage Matrix

| Requirement | Barrel | Public Surface | Assertions |
| --- | --- | --- | --- |
| REQ-05 | `zuraffa_messaging_platform_interface.dart` | `MessagingChannelContract`, `ZuraffaMessagingPlatform`, `ZuraffaMessagingPlatformFailure`, `ZuraffaMessagingPlatformFailureMapper` | Versioned contract constants, unimplemented error, token check rejecting non-extending impostors, failure mapping preserving diagnostic message/cause/stack |
| REQ-06 | `testing.dart` | `FakeZuraffaMessagingPlatform`, `runZuraffaMessagingPlatformConformance` | Recorded invocation & scripted reply, idempotent dispose conformance pass, assertion rejection of undeclared probe methods |
