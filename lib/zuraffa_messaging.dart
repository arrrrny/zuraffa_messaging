/// zuraffa_messaging — interface-based messaging for the Zuraffa
/// ecosystem.
///
/// Any messaging backend (SMS gateway, push service, SMTP, chat
/// webhook) implements [MessageTransport] behind one channel-routed
/// facade: apps send through [MessagingService.send] with a channel
/// name, and transports stay swappable per channel.
///
/// ```dart
/// final messaging = MessagingService()
///   ..register(InMemoryTransport('sms'));
/// final message = await messaging.send('sms', OutboundMessage(
///     senderId: 'app', recipientId: '+1555…', body: 'Code 1234'));
/// ```
library;

export 'src/domain/transport/message_transport.dart';
export 'src/data/transport/in_memory_transport.dart';
export 'src/domain/entities/enums/message_delivery_state.dart';
export 'src/domain/entities/message/message.dart';
export 'src/messaging_service.dart';
export 'src/platform/messaging_bridge.dart';
export 'src/platform/messaging_channel_contract.dart';
export 'src/platform/bridge_transport.dart';
