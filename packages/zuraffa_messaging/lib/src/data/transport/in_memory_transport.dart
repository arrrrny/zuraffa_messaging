import 'package:zuraffa_core/runtime.dart';

import '../../domain/entities/enums/message_delivery_state.dart';
import '../../domain/entities/message/message.dart';
import '../../domain/failure/messaging_failures.dart';
import '../../domain/transport/message_transport.dart';

/// Pure-Dart transport (test/dev): records sends, scripts outcomes.
class InMemoryTransport implements MessageTransport {
  @override
  final String channel;

  /// Every message sent through this transport, in order.
  final List<Message> sent = [];

  /// Recipients this transport refuses (undeliverable).
  final Set<String> blockedRecipients = {};

  /// Ids acknowledged so far.
  final List<String> acknowledged = [];

  /// Sequence for generated message ids.
  int _sequence = 0;

  InMemoryTransport(this.channel);

  @override
  Future<Result<Message, AppFailure>> send(
    OutboundMessage message,
    ZfaContext context,
  ) async {
    if (blockedRecipients.contains(message.recipientId)) {
      return Err(
        MessagingFailures.undeliverable(
          message.recipientId,
          'recipient is blocked on this transport',
        ),
      );
    }
    final sent_ = Message.fromTrusted(
      id: 'msg-$channel-${_sequence++}',
      senderId: message.senderId,
      recipientId: message.recipientId,
      subject: message.subject,
      body: message.body,
      sentAt: DateTime.now().millisecondsSinceEpoch,
      state: MessageDeliveryState.sent,
    );
    sent.add(sent_);
    return Ok(sent_);
  }

  @override
  Future<Result<bool, AppFailure>> acknowledge(
    String messageId,
    ZfaContext context,
  ) async {
    acknowledged.add(messageId);
    return const Ok(true);
  }
}
