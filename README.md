# zuraffa_messaging

Interface-based messaging for the Zuraffa ecosystem — any messaging backend (SMS gateway, push service, SMTP, chat webhook) implements **MessageTransport** behind one channel-routed facade.

## Usage

```dart
final messaging = MessagingService()
  ..register(InMemoryTransport(sms))   // swap in a TwilioTransport, FcmTransport, …
  ..register(InMemoryTransport(push));

final message = await messaging.send(sms, OutboundMessage(
  senderId: app, recipientId: +1555…, body: Code 1234));
await messaging.markRead(message.id);
```

## Design

- **MessageTransport** — one adapter interface per channel: send + acknowledge (receipts). The datasource pattern applied to transports.
- **MessagingService** — channel routing (no transport registered = typed error), send history, markRead receipts.
- **InMemoryTransport** — pure-Dart default with send recording, blocked-recipient scripting, and acknowledgment logs.
- **Message** entity + **MessageDeliveryState** enum via the zfa CLI (Zorphy).
- Typed MessagingException (no_transport / undeliverable).
