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

/// Recoverable, typed messaging error.
class MessagingException implements Exception {
  /// Machine-readable reason, stable across releases.
  final String code;

  /// Human-readable description.
  final String message;

  const MessagingException(this.code, this.message);

  /// The transport cannot resolve/reach the recipient.
  factory MessagingException.undeliverable(String recipient, String detail) =>
      MessagingException(
        'undeliverable',
        'Cannot deliver to "$recipient": $detail',
      );

  /// No transport is registered for the requested channel.
  factory MessagingException.noTransport(String channel) => MessagingException(
    'no_transport',
    'No messaging transport registered for "$channel".',
  );

  @override
  String toString() => 'MessagingException($code): $message';
}

/// One transport adapter (SMS gateway, push service, SMTP, chat
/// webhook…) behind a single interface — the datasource pattern applied
/// to messaging (spec 001: any type of messaging app builds on this).
abstract class MessageTransport {
  /// The channel this transport serves (e.g. `sms`, `push`, `email`).
  String get channel;

  /// Sends [message]; returns the persisted domain Message with the
  /// transport's verdict applied. Throws [MessagingException] on
  /// undeliverable input — never for delivery retries.
  Future<Message> send(OutboundMessage message);

  /// Marks [messageId] as read/delivered when the transport supports
  /// receipts; a no-op otherwise. Returns whether it was applied.
  Future<bool> acknowledge(String messageId);
}
