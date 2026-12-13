// GENERATED TEST — `zfa tdd gen U9` (spec 044-test-tdd-generation).
//
// behavior_id: U9
// source_criterion: FR-009, Message
// kind: unit
// description: Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toWire` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.
//
// This test asserts the observable behavior described above.

library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/001-messaging-port/tdd/u9_subject.dart' as subject;

void main() {
  group('U9 (FR-009, Message)', () {
    test('U9 — Entity contracts: `MessageDeliveryState` MUST expose exactly the seven lifecycle states (`queued`, `sending`, `sent`, `delivered`, `read`, `failed`, `cancelled`); `Message` MUST round-trip `toWire` → `fromJson` preserving every field; `copyWith` MUST replace only the given fields; equality MUST be field-based.', () {
      expect(MessageDeliveryState.values.map((s) => s.name), [
        'queued',
        'sending',
        'sent',
        'delivered',
        'read',
        'failed',
        'cancelled',
      ]);

      final message = subject.subject_u9();
      expect(message.id, 'msg-sms-0');
      expect(message.senderId, 'app');
      expect(message.recipientId, '+15550001111');
      expect(message.subject, 'Code');
      expect(message.body, 'Code 1234');
      expect(message.sentAt, 1725888000000);
      expect(message.state, MessageDeliveryState.sent);

      final round = Message.fromJson(message.toWire()).getOrThrow();
      expect(round.id, message.id);
      expect(round.senderId, message.senderId);
      expect(round.recipientId, message.recipientId);
      expect(round.subject, message.subject);
      expect(round.body, message.body);
      expect(round.sentAt, message.sentAt);
      expect(round.state, message.state);

      final copied = message.copyWith(body: 'Edited');
      expect(copied.body, 'Edited');
      expect(copied.id, message.id);
      expect(copied.senderId, message.senderId);
      expect(copied.recipientId, message.recipientId);
      expect(copied.subject, message.subject);
      expect(copied.sentAt, message.sentAt);
      expect(copied.state, message.state);

      final twin = Message.fromTrusted(
        id: message.id,
        senderId: message.senderId,
        recipientId: message.recipientId,
        subject: message.subject,
        body: message.body,
        sentAt: message.sentAt,
        state: message.state,
      );
      expect(twin, equals(message));
      expect(twin, isNot(equals(copied)));
    });
  });
}
