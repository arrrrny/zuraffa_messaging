import 'package:get_it/get_it.dart';
import 'package:zuraffa/zuraffa.dart';

import 'domain/entities/message/message.dart';
import 'domain/transport/message_transport.dart';

export 'domain/transport/message_transport.dart';

/// The app-facing messaging facade: channel-routed sending over the
/// registered transports, message history, and read receipts.
///
/// ```dart
/// final messaging = MessagingService()
///   ..register(InMemoryTransport('sms'))
///   ..register(InMemoryTransport('push'));
///
/// final message = await messaging.send('sms', OutboundMessage(
///   senderId: 'app', recipientId: '+90555…', body: 'Code 1234'));
/// await messaging.markRead(message.id);
/// ```
class MessagingService {
  /// Transports by channel.
  final Map<String, MessageTransport> _transports = {};

  /// Successfully sent messages, in send order.
  final List<Message> _history = [];

  /// Registers a transport for its channel; a second registration for
  /// the same channel replaces the first (last wins, test-friendly).
  void register(MessageTransport transport) {
    _transports[transport.channel] = transport;
  }

  /// The registered channels.
  Iterable<String> get channels => List.unmodifiable(_transports.keys);

  /// Sends [message] through the transport registered for [channel];
  /// throws [MessagingException.noTransport] when none is registered and
  /// surfaces transport undeliverability verbatim.
  Future<Message> send(String channel, OutboundMessage message) async {
    final transport = _transports[channel];
    if (transport == null) {
      throw MessagingException.noTransport(channel);
    }
    final sent = await transport.send(message);
    _history.add(sent);
    return sent;
  }

  /// Marks [messageId] read via the transport that sent it (best-effort:
  /// returns false when the message is unknown).
  Future<bool> markRead(String messageId) async {
    final message = _history.where((m) => m.id == messageId).firstOrNull;
    if (message == null) return false;
    final transport = _transports.values
        .where((t) => message.id.startsWith('msg-${t.channel}-'))
        .firstOrNull;
    if (transport == null) return false;
    return transport.acknowledge(messageId);
  }

  /// Every message successfully sent through this service.
  List<Message> get history => List.unmodifiable(_history);
}

/// Registers the messaging stack onto [getIt]. Transports are
/// registered on the service after construction.
void registerMessagingDependencies(GetIt getIt) {
  getIt.registerLazySingleton<MessagingService>(MessagingService.new);
}
