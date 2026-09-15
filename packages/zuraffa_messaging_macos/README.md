# zuraffa_messaging_macos

The macOS implementation of [zuraffa_messaging](https://pub.dev/packages/zuraffa_messaging):
the native messaging-store plugin (`ZuraffaMessagingPlugin`, Swift) persisting
the send log in **UserDefaults**, plus the **contract conformance kit**
host apps run their wired channel against.

## What's in the box

- `macos/` — the native `ZuraffaMessagingPlugin` Flutter plugin serving the
  shared channel contract.
- `MacosMessagingContract` — the macOS pinning of
  `MessagingChannelContract.shared`: platform identifier, native plugin type
  name, and the verbatim contract (channel `plugins.zuraffa.dev/messaging`,
  method table `send · acknowledge · blockRecipient · sent · reset`, error
  code `undeliverable`, the `msg-<channel>-<n>` id grammar).

## Usage

Add the platform package next to the app-facing package; then wire the Dart
side over the injected bridge (see the
[core README](https://pub.dev/packages/zuraffa_messaging)):

```dart
final messaging = MessagingService()
  ..register(BridgeTransport('sms', MethodChannelBridge()));
```

Diff-check the wired channel against the shipped contract:

```dart
final kit = const MacosMessagingContract();
expect(kit.contract, MessagingChannelContract.shared);
```
