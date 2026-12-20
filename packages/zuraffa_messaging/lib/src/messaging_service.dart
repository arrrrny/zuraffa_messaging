import 'package:zuraffa_core/runtime.dart';

import 'domain/entities/message/message.dart';
import 'domain/failure/messaging_failures.dart';
import 'domain/transport/message_transport.dart';

export 'domain/transport/message_transport.dart';

/// The app-facing messaging facade: channel-routed sending over the
/// registered transports, message history, and read receipts.
///
/// Transports are constructor-injected (or registered later); every call
/// takes the ambient [ZfaContext] and answers a typed [Result]:
///
/// ```dart
/// final messaging = MessagingService([InMemoryTransport('sms')]);
/// final result = await messaging.send(
///   'sms',
///   OutboundMessage(senderId: 'app', recipientId: '+1555…', body: 'Code 1234'),
///   ZfaContext.root(),
/// );
/// result.fold(
///   (message) => print('sent ${message.id}'),
///   (failure) => print('failed: ${failure.message}'),
/// );
/// ```
class MessagingService {
  /// Creates the facade, optionally with its transports injected.
  MessagingService([Iterable<MessageTransport> transports = const []]) {
    for (final transport in transports) {
      _transports[transport.channel] = transport;
    }
  }

  /// Transports by channel.
  final Map<String, MessageTransport> _transports = {};

  /// Successfully sent messages, in send order.
  final List<Message> _history = [];

  /// Registers a transport for its channel; a second registration for
  /// the same channel replaces the first (last wins, test-friendly).
  ///
  /// Answers [Ok] once the registration landed, or the context's typed abort
  /// failure ([Err]) when [context] is already done.
  Result<void, AppFailure> register(
    MessageTransport transport,
    ZfaContext context,
  ) {
    final abort = context.abortFailure;
    if (abort != null) return Err(abort);
    _transports[transport.channel] = transport;
    return const Ok<void, AppFailure>(null);
  }

  /// The registered channels, as an unmodifiable snapshot.
  Result<List<String>, AppFailure> channels(ZfaContext context) {
    final abort = context.abortFailure;
    if (abort != null) return Err(abort);
    return Ok(List.unmodifiable(_transports.keys));
  }

  /// Sends [message] through the transport registered for [channel].
  ///
  /// An [Err] carries [MessagingFailures.noTransport] when none is
  /// registered, otherwise the transport's own failure. Only an [Ok] enters
  /// the [history].
  Future<Result<Message, AppFailure>> send(
    String channel,
    OutboundMessage message,
    ZfaContext context,
  ) async {
    final transport = _transports[channel];
    if (transport == null) {
      return Err(MessagingFailures.noTransport(channel));
    }
    final result = await transport.send(message, context);
    final sent = result.valueOrNull;
    if (sent != null) _history.add(sent);
    return result;
  }

  /// Marks [messageId] read via the transport that sent it (best-effort:
  /// the [Ok] carries false when the message is unknown).
  Future<Result<bool, AppFailure>> markRead(
    String messageId,
    ZfaContext context,
  ) async {
    Message? message;
    for (final candidate in _history) {
      if (candidate.id == messageId) {
        message = candidate;
        break;
      }
    }
    if (message == null) return const Ok(false);

    MessageTransport? transport;
    // Longest channel first: `msg-sms-old-0` must route to `sms-old`, not to
    // the shorter `sms` prefix.
    final candidates = _transports.values.toList()
      ..sort((a, b) => b.channel.length.compareTo(a.channel.length));
    for (final candidate in candidates) {
      if (message.id.startsWith('msg-${candidate.channel}-')) {
        transport = candidate;
        break;
      }
    }
    if (transport == null) return const Ok(false);
    return transport.acknowledge(messageId, context);
  }

  /// Every message successfully sent through this service, as an
  /// unmodifiable snapshot.
  Result<List<Message>, AppFailure> history(ZfaContext context) {
    final abort = context.abortFailure;
    if (abort != null) return Err(abort);
    return Ok(List.unmodifiable(_history));
  }

  /// Releases the registered transports and history. Idempotent.
  ///
  /// Teardown always runs, even on a done [context]: a cancelled app still
  /// releases what it holds. The [Ok] reports the release itself.
  Result<void, AppFailure> dispose(ZfaContext context) {
    _transports.clear();
    _history.clear();
    return const Ok<void, AppFailure>(null);
  }
}
