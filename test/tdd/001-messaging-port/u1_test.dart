// GENERATED TEST — `zfa tdd gen U1` (spec 044-test-tdd-generation).
//
// behavior_id: U1
// source_criterion: FR-001, MessageTransport.send
// kind: unit
// description: `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body.
//
// Hand-delta seam (issue #1308): the vacuous-guard was replaced with an
// assertion on the observable outcome named by the behavior description.
library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/001-messaging-port/u1_subject.dart' as subject;

void main() {
  group('U1 (FR-001, MessageTransport.send)', () {
    test('U1 — `OutboundMessage` MUST be const-constructible with safe defaults — `subject` defaults to the empty string and `metadata` to an empty map — so minimal send sites need only sender, recipient, and body.', () {
      final result = subject.subject_u1(null);
      // Const-constructibility is proven at compile time below; the
      // minimal send site names only sender, recipient, and body.
      const minimal = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'Code 1234',
      );
      expect(result, isA<OutboundMessage>());
      final message = result! as OutboundMessage;
      expect(message.subject, '');
      expect(message.metadata, isEmpty);
      expect(message.senderId, minimal.senderId);
      expect(message.recipientId, minimal.recipientId);
      expect(message.body, minimal.body);
    });
  });
}
