# zuraffa_messaging example

A fully working messaging demo on **android, ios and macos**: register
transports, send per channel, read the sent history, and acknowledge with
`markRead`.

| Plugin operation | Where in the app |
| --- | --- |
| `register(Transport)` | two in-memory transports (`sms`, `push`) are registered at startup — the Transports card shows the live channels |
| `send(channel, OutboundMessage)` | the compose card (channel picker includes `email` with no transport, to exercise the error) |
| `markRead(messageId)` | the per-message button in the sent-history feed |
| `messages` | the sent-history feed (send order, delivery state) |
| `MessagingException` | surfaced verbatim in the error banner (`no_transport`) |

The in-memory transports are the template's simulator seam. The federated
packages (`zuraffa_messaging_android` / `_ios` / `_macos`) pin the native
plugin contracts (`ZuraffaMessagingPlugin` serving
`MessagingChannelContract.shared`) — host apps register their real
transports the same way.

## Run

```sh
flutter pub get
flutter run            # pick an android / ios / macos device
```

`macos/Flutter/GeneratedPluginRegistrant.swift` is tracked on purpose: it is
the resolved registration of the macOS adapter (`zuraffa_messaging_macos`)
that the app-facing package endorses, so a `flutter pub get` / build
regenerates exactly this content instead of churning the file.

The widget test drives the complete flow (send → history → markRead →
the no_transport error) as executable documentation.

This example follows the general zuraffa plugin-example contract —
`~/Developer/zuraffa/templates/plugin-example/TEMPLATE.md` (scaffold,
real-driver-first composition root, simulator switch, one panel per
operation, verbatim error banner, full-flow widget test, verification
checklist).
