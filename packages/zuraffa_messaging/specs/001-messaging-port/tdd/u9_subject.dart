// GENERATED STUB — `zfa tdd gen U9` (spec 044-test-tdd-generation).
//
// behavior_id: U9
// source_criterion: FR-009, Message
// description: Entity contracts over the zorphy v3 entity.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_messaging/zuraffa_messaging.dart';

Message subject_u9() => Message.fromTrusted(
  id: 'msg-sms-0',
  senderId: 'app',
  recipientId: '+15550001111',
  subject: 'Code',
  body: 'Code 1234',
  sentAt: 1725888000000,
  state: MessageDeliveryState.sent,
);
