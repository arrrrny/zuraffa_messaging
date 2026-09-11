// GENERATED STUB — `zfa tdd gen U5` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U5
// source_criterion: FR-005, MessagingService.send, MessageTransport.send
// description: Transport failures MUST surface verbatim through `MessagingService.send` — the typed `MessagingException` reaches the caller unmodified and any transport-thrown exception is never wrapped, swallowed, or converted — and failed sends MUST NOT enter the history.
//
// CONTRACT-DERIVED SUBJECT (issue #1259): the signature below is
// derived from the spec's declared Layer Contract:
//
//     send(String, OutboundMessage) -> Message
//
// Hand-implemented (issue #1308 hand-delta seam): drives a
// `MessagingService` whose channel `sms` transport scripts failures —
// [ScriptedFailureTransport.throwsWhen] decides between the typed
// undeliverable failure and an arbitrary exception — so the subject
// exercises verbatim failure surfacing through the facade.
// The subject name is derived from the behavior id and is deliberately
// snake_cased (issue #1035).
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_messaging/zuraffa_messaging.dart';

final ScriptedFailureTransport _failingTransport = ScriptedFailureTransport(
  'sms',
);

final MessagingService _service = MessagingService()
  ..register(_failingTransport);

/// The scripted transport the test asserts against.
ScriptedFailureTransport get failingTransport => _failingTransport;

Object? subject_u5(String text, Object? outboundmessage) {
  return _service.send(text, outboundmessage! as OutboundMessage);
}

/// A transport whose [send] throws the scripted failure.
class ScriptedFailureTransport implements MessageTransport {
  ScriptedFailureTransport(this.channel);

  @override
  final String channel;

  /// When non-null, [send] throws exactly this object.
  Object? throwsWhen;

  /// Messages that passed through [send] without a scripted failure.
  final List<Message> sent = [];

  @override
  Future<Message> send(OutboundMessage message) async {
    final failure = throwsWhen;
    if (failure != null) {
      throw failure;
    }
    final persisted = Message(
      id: 'msg-$channel-0',
      senderId: message.senderId,
      recipientId: message.recipientId,
      subject: message.subject,
      body: message.body,
      sentAt: 0,
      state: MessageDeliveryState.sent,
    );
    sent.add(persisted);
    return persisted;
  }

  @override
  Future<bool> acknowledge(String messageId) async => true;
}
