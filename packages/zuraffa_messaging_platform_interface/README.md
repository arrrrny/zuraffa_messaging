# zuraffa_messaging_platform_interface

The platform contract of the [zuraffa_messaging](https://pub.dev/packages/zuraffa_messaging)
federated plugin: the versioned channel contract, the token-verified platform
seam every native implementation extends, and the conformance kit they run.

## What's in the box

- `MessagingChannelContract` — the versioned wire contract shared by the
  android, ios and macos adapters: channel
  `plugins.zuraffa.dev/messaging`, the method table
  `send · acknowledge · blockRecipient · sent · reset`, the `undeliverable`
  error code, the record fields, and the `msg-<channel>-<n>` id grammar.
- `ZuraffaMessagingPlatform` — the `PlatformInterface` seam over
  `ZfaPlatformPort` / `ZfaPlatformPortRegistry` (`zuraffa_core`): one
  resettable instance slot, an idempotent `dispose()`, and the typed
  `ZuraffaMessagingPlatformFailure` (+ mapper) a native error crosses as.
- `testing.dart` — the recording fake and
  `runZuraffaMessagingPlatformConformance` for platform implementations.

## Usage

An implementation extends the seam and installs itself:

```dart
final class MyMessagingPlatform extends ZuraffaMessagingPlatform {
  static void registerWith() {
    ZuraffaMessagingPlatform.instance = MyMessagingPlatform();
  }

  @override
  Future<Object?> invoke(String method, Object? arguments) async {
    // forward over the MessagingChannelContract.shared channel
  }
}
```

App-facing code (and `BridgeTransport` in `zuraffa_messaging`) talks to
`ZuraffaMessagingPlatform.instance`; the endorsed adapter package installs the
implementation through its `dartPluginClass` `registerWith()`.
