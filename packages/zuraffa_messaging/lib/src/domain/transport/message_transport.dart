import 'package:zuraffa_core/runtime.dart';

import '../entities/message/message.dart';

/// A message prepared for sending through a transport.
class OutboundMessage {
  /// The logical sender identity (user id, service name, phone number…).
  final String senderId;

  /// The logical recipient identity.
  final String recipientId;

  /// Subject line (empty string when the transport has none).
  final String subject;

  /// The message body.
  final String body;

  /// Transport-specific metadata (thread ids, priorities, headers…).
  final Map<String, Object?> metadata;

  const OutboundMessage({
    required this.senderId,
    required this.recipientId,
    this.subject = '',
    required this.body,
    this.metadata = const {},
  });
}

/// One transport adapter (SMS gateway, push service, SMTP, chat
/// webhook…) behind a single interface — the datasource pattern applied
/// to messaging (spec 001: any type of messaging app builds on this).
///
/// The port is v8-shaped: every method takes the ambient [ZfaContext] as its
/// trailing parameter and answers a typed [Result] over [AppFailure] instead
/// of throwing.
abstract class MessageTransport {
  /// The channel this transport serves (e.g. `sms`, `push`, `email`).
  String get channel;

  /// Sends [message]; the [Ok] carries the persisted domain [Message] with the
  /// transport's verdict applied. An [Err] carries the mapped transport
  /// failure.
  Future<Result<Message, AppFailure>> send(
    OutboundMessage message,
    ZfaContext context,
  );

  /// Marks [messageId] as read/delivered when the transport supports
  /// receipts; a no-op otherwise. The [Ok] carries whether it was applied.
  Future<Result<bool, AppFailure>> acknowledge(
    String messageId,
    ZfaContext context,
  );
}
