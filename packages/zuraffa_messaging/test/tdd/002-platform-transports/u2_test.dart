// GENERATED TEST — `zfa tdd gen U2` (spec 044-test-tdd-generation).
//
// behavior_id: U2
// source_criterion: FR-002, BridgeTransport.send, Message
// kind: unit
// description: `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.
//
// This test asserts the observable behavior described above. It is
// "honest red" on first execution: the paired subject at
// `../../../specs/002-platform-transports/tdd/u2_subject.dart` is unimplemented, so the test fails through an
// assertion (not an uncaught error, compile/load error, skip, or
// placeholder). Replace the subject's
// stub body with real implementation to make this test pass.
library;

import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/002-platform-transports/tdd/u2_subject.dart'
    show u2Bridge, u2Reply;
import '../../../specs/002-platform-transports/tdd/u2_subject.dart' as subject;

void main() {
  group('U2 (FR-002, BridgeTransport.send, Message)', () {
    test('U2 — `BridgeTransport` MUST implement `MessageTransport` for a channel by invoking method `send` with the arguments map carrying the channel and every outbound field (senderId, recipientId, subject, body, metadata), and MUST decode the reply record map into a `Message` preserving the native id, fields, `sentAt`, and delivery state verbatim.', () async {
      const outbound = OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        subject: 'Code',
        body: 'Code 1234',
        metadata: {'thread': 't-1'},
      );
      u2Reply = {
        'id': 'msg-sms-0',
        'senderId': 'app',
        'recipientId': '+15550001111',
        'subject': 'Code',
        'body': 'Code 1234',
        'sentAt': 1725888000000,
        'state': 'sent',
      };

      final message = (await subject.subject_u2(
        outbound,
      ) as Result<Message, AppFailure>).valueOrNull!;

      final call = u2Bridge.calls.single;
      expect(call.method, 'send');
      final args = call.arguments as Map;
      expect(args['channel'], 'sms');
      expect(args['senderId'], 'app');
      expect(args['recipientId'], '+15550001111');
      expect(args['subject'], 'Code');
      expect(args['body'], 'Code 1234');
      expect(args['metadata'], {'thread': 't-1'});

      expect(message.id, 'msg-sms-0');
      expect(message.senderId, 'app');
      expect(message.recipientId, '+15550001111');
      expect(message.subject, 'Code');
      expect(message.body, 'Code 1234');
      expect(message.sentAt, 1725888000000);
      expect(message.state, MessageDeliveryState.sent);
    });
  });
}
