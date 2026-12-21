// GENERATED STUB — `zfa tdd gen U5` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U5
// source_criterion: FR-005, MessagingService.send, MessageTransport.send
// description: Transport failures MUST surface verbatim through `MessagingService.send` — the typed failure reaches the caller unmodified and any transport-thrown error is normalized at the boundary into a typed `AppFailure` — and failed sends MUST NOT enter the history.
//
// CONTRACT-DERIVED SUBJECT (issue #1259): the signature below is
// derived from the spec's declared Layer Contract:
//
//     send(String, OutboundMessage, ZfaContext) -> Result<Message, AppFailure>
//
// Hand-implemented (issue #1308 hand-delta seam): drives a
// `MessagingService` whose channel `sms` transport scripts failures —
// [ScriptedFailureTransport.failureWhen] decides between a typed failure and
// a normalized arbitrary error.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

final ScriptedFailureTransport _failingTransport = ScriptedFailureTransport(
  'sms',
);

final MessagingService _service = MessagingService()
  ..register(_failingTransport, ZfaContext.root());

/// The scripted transport the test asserts against.
ScriptedFailureTransport get failingTransport => _failingTransport;

Object? subject_u5(String text, Object? outboundmessage) {
  return _service.send(
    text,
    outboundmessage! as OutboundMessage,
    ZfaContext.root(),
  );
}

/// A transport whose [send] answers the scripted failure.
class ScriptedFailureTransport implements MessageTransport {
  ScriptedFailureTransport(this.channel);

  @override
  final String channel;

  /// When non-null, [send] answers exactly this failure.
  AppFailure? failureWhen;

  /// Messages that passed through [send] without a scripted failure.
  final List<Message> sent = [];

  @override
  Future<Result<Message, AppFailure>> send(
    OutboundMessage message,
    ZfaContext context,
  ) async {
    final failure = failureWhen;
    if (failure != null) {
      return Err(failure);
    }
    final persisted = Message.fromTrusted(
      id: 'msg-$channel-0',
      senderId: message.senderId,
      recipientId: message.recipientId,
      subject: message.subject,
      body: message.body,
      sentAt: 0,
      state: MessageDeliveryState.sent,
    );
    sent.add(persisted);
    return Ok(persisted);
  }

  @override
  Future<Result<bool, AppFailure>> acknowledge(
    String messageId,
    ZfaContext context,
  ) async => const Ok(true);
}
