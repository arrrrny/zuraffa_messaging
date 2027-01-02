import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

import '../domain/entities/enums/message_delivery_state.dart';
import '../domain/entities/message/message.dart';
import '../domain/failure/messaging_failures.dart';
import '../domain/transport/message_transport.dart';
import 'messaging_bridge.dart';

/// A [MessageTransport] whose native store lives behind a
/// [MessagingBridge] — the platform-package transport. One instance
/// per messaging channel; the method-channel name is the contract's.
///
/// Failures are mapped at this boundary into typed [AppFailure]s: a
/// bridge `undeliverable` carries the recipient verbatim; every other
/// bridge error maps through [MessagingFailures.platform]; a reply that
/// does not decode is an `invalid_platform_response` naming the
/// offending field.
class BridgeTransport implements MessageTransport {
  @override
  final String channel;

  final MessagingBridge bridge;

  BridgeTransport(this.channel, this.bridge);

  @override
  Future<Result<Message, AppFailure>> send(
    OutboundMessage message,
    ZfaContext context,
  ) async {
    final reply = await _invoke('send', {
      'channel': channel,
      'senderId': message.senderId,
      'recipientId': message.recipientId,
      'subject': message.subject,
      'body': message.body,
      'metadata': message.metadata,
    });
    return reply.flatMap(
      (record) => _decodeRecord(record, context: 'send reply'),
    );
  }

  @override
  Future<Result<bool, AppFailure>> acknowledge(
    String messageId,
    ZfaContext context,
  ) async {
    final reply = await _invoke('acknowledge', {'messageId': messageId});
    return reply.flatMap((applied) {
      if (applied is bool) return Ok<bool, AppFailure>(applied);
      return Err(
        MessagingFailures.invalidPlatformResponse(
          'acknowledge reply for "$messageId" is not a bool: $applied',
        ),
      );
    });
  }

  /// Scripts a blocked recipient on the native store (the native side
  /// answers later sends with the `undeliverable` error code).
  Future<Result<void, AppFailure>> blockRecipient(String recipient) async {
    final reply = await _invoke('blockRecipient', {'recipient': recipient});
    return reply.isErr
        ? Err(reply.errorOrNull!)
        : const Ok<void, AppFailure>(null);
  }

  /// The native send log, decoded in native order.
  Future<Result<List<Message>, AppFailure>> sentLogs() async {
    final reply = await _invoke('sent', null);
    return reply.flatMap((records) {
      if (records is! List) {
        return Err(
          MessagingFailures.invalidPlatformResponse(
            'sent reply is not a list: $records',
          ),
        );
      }
      final decoded = <Message>[];
      for (final record in records) {
        final result = _decodeRecord(record, context: 'sent log');
        if (result.isErr) return Err(result.errorOrNull!);
        decoded.add(result.valueOrNull!);
      }
      return Ok<List<Message>, AppFailure>(decoded);
    });
  }

  /// Clears the native store (test/dev harness).
  Future<Result<void, AppFailure>> reset() async {
    final reply = await _invoke('reset', null);
    return reply.isErr
        ? Err(reply.errorOrNull!)
        : const Ok<void, AppFailure>(null);
  }

  Future<Result<Object?, AppFailure>> _invoke(
    String method,
    Object? arguments,
  ) async {
    try {
      return Ok(await bridge.invoke(method, arguments));
    } on MessagingBridgeException catch (error) {
      if (error.code == 'undeliverable') {
        final recipient = arguments is Map
            ? arguments['recipientId'] ?? arguments['recipient']
            : null;
        return Err(
          MessagingFailures.undeliverable('$recipient', error.message),
        );
      }
      return Err(MessagingFailures.platform(error.code, error.message));
    } on Exception catch (error, stackTrace) {
      return Err(AppFailure.from(error, stackTrace));
    }
  }

  Result<Message, AppFailure> _decodeRecord(
    Object? record, {
    required String context,
  }) {
    if (record is! Map) {
      return Err(
        MessagingFailures.invalidPlatformResponse(
          '$context is not a record map: $record',
        ),
      );
    }
    for (final field in MessagingChannelContract.shared.recordFields) {
      if (!record.containsKey(field)) {
        return Err(
          MessagingFailures.invalidPlatformResponse(
            '$context is missing "$field"',
          ),
        );
      }
      if (field != 'sentAt' && field != 'state' && record[field] is! String) {
        return Err(
          MessagingFailures.invalidPlatformResponse(
            '$context carries non-string "$field": ${record[field]}',
          ),
        );
      }
    }
    final Object? stateName = record['state'];
    final MessageDeliveryState? state = stateName is String
        ? MessageDeliveryState.values.asNameMap()[stateName]
        : null;
    if (state == null) {
      return Err(
        MessagingFailures.invalidPlatformResponse(
          '$context carries unknown delivery state "$stateName"',
        ),
      );
    }
    final Object? sentAt = record['sentAt'];
    if (sentAt is! int) {
      return Err(
        MessagingFailures.invalidPlatformResponse(
          '$context carries non-int "sentAt": $sentAt',
        ),
      );
    }
    return Ok(
      Message.fromTrusted(
        id: '${record['id']}',
        senderId: '${record['senderId']}',
        recipientId: '${record['recipientId']}',
        subject: '${record['subject']}',
        body: '${record['body']}',
        sentAt: sentAt,
        state: state,
      ),
    );
  }
}
