import '../domain/entities/enums/message_delivery_state.dart';
import '../domain/entities/message/message.dart';
import '../domain/transport/message_transport.dart';
import 'messaging_bridge.dart';
import 'messaging_channel_contract.dart';

/// A [MessageTransport] whose native store lives behind a
/// [MessagingBridge] — the platform-package transport. One instance
/// per messaging channel; the method-channel name is the contract's.
///
/// Failures: a bridge error with code `undeliverable` surfaces as the
/// typed `MessagingException.undeliverable` with the recipient
/// verbatim; every other failure propagates verbatim; a reply that
/// does not decode raises the typed `MessagingException` with code
/// `invalid_platform_response` naming the offending field.
class BridgeTransport implements MessageTransport {
  @override
  final String channel;

  final MessagingBridge bridge;

  BridgeTransport(this.channel, this.bridge);

  @override
  Future<Message> send(OutboundMessage message) async {
    final record = await _invoke('send', {
      'channel': channel,
      'senderId': message.senderId,
      'recipientId': message.recipientId,
      'subject': message.subject,
      'body': message.body,
      'metadata': message.metadata,
    });
    return _decodeRecord(record, context: 'send reply');
  }

  @override
  Future<bool> acknowledge(String messageId) async {
    final applied = await _invoke('acknowledge', {'messageId': messageId});
    if (applied is bool) return applied;
    throw MessagingException(
      'invalid_platform_response',
      'acknowledge reply for "$messageId" is not a bool: $applied',
    );
  }

  /// Scripts a blocked recipient on the native store (the native side
  /// answers later sends with the `undeliverable` error code).
  Future<void> blockRecipient(String recipient) async {
    await _invoke('blockRecipient', {'recipient': recipient});
  }

  /// The native send log, decoded in native order.
  Future<List<Message>> sentLogs() async {
    final records = await _invoke('sent', null);
    if (records is! List) {
      throw MessagingException(
        'invalid_platform_response',
        'sent reply is not a list: $records',
      );
    }
    return [
      for (final record in records) _decodeRecord(record, context: 'sent log'),
    ];
  }

  /// Clears the native store (test/dev harness).
  Future<void> reset() => _invoke('reset', null);

  Future<Object?> _invoke(String method, Object? arguments) async {
    try {
      return await bridge.invoke(method, arguments);
    } on MessagingBridgeException catch (error) {
      if (error.code == 'undeliverable') {
        final recipient = arguments is Map
            ? arguments['recipientId'] ?? arguments['recipient']
            : null;
        throw MessagingException.undeliverable('$recipient', error.message);
      }
      rethrow;
    }
  }

  Message _decodeRecord(Object? record, {required String context}) {
    if (record is! Map) {
      throw MessagingException(
        'invalid_platform_response',
        '$context is not a record map: $record',
      );
    }
    for (final field in MessagingChannelContract.shared.recordFields) {
      if (!record.containsKey(field)) {
        throw MessagingException(
          'invalid_platform_response',
          '$context is missing "$field"',
        );
      }
    }
    final Object? stateName = record['state'];
    final MessageDeliveryState state;
    try {
      state = MessageDeliveryState.values.byName('$stateName');
    } on ArgumentError {
      throw MessagingException(
        'invalid_platform_response',
        '$context carries unknown delivery state "$stateName"',
      );
    }
    final Object? sentAt = record['sentAt'];
    if (sentAt is! int) {
      throw MessagingException(
        'invalid_platform_response',
        '$context carries non-int "sentAt": $sentAt',
      );
    }
    return Message(
      id: '${record['id']}',
      senderId: '${record['senderId']}',
      recipientId: '${record['recipientId']}',
      subject: '${record['subject']}',
      body: '${record['body']}',
      sentAt: sentAt,
      state: state,
    );
  }
}
