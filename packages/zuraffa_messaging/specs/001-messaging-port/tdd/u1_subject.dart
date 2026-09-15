// GENERATED STUB — `zfa tdd gen U1` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U1
// source_criterion: FR-001, MessageTransport.send
// description: `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body.
//
// Hand-implemented (issue #1308 hand-delta seam): the subject performs
// the minimal const construction the behavior declares — only sender,
// recipient, and body are named; subject and metadata take their safe
// defaults.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// Subject for behavior U1 — the minimal const send site.
Object? subject_u1(Object? outboundmessage) {
  const minimal = OutboundMessage(
    senderId: 'app',
    recipientId: '+15550001111',
    body: 'Code 1234',
  );
  return minimal;
}
