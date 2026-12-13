// GENERATED TEST — `zfa tdd gen U4` (spec 044-test-tdd-generation).
//
// behavior_id: U4
// source_criterion: FR-004, MessagingService.send
// kind: unit
// description: `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel answers the typed `no_transport` failure.
//
// Hand-delta seam (issue #1308): the vacuous-guard was replaced with an
// assertion on the observable outcome named by the behavior description.

import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/001-messaging-port/tdd/u4_subject.dart'
    show firstTransport, secondTransport;
import '../../../specs/001-messaging-port/tdd/u4_subject.dart' as subject;

void main() {
  group('U4 (FR-004, MessagingService.send)', () {
    test('U4 — `MessagingService` MUST route sends per channel through a last-wins transport map — a later registration for the same channel replaces the earlier one — and sending on an unregistered channel answers the typed `no_transport` failure.', () async {
      final outbound = const OutboundMessage(
        senderId: 'app',
        recipientId: '+15550001111',
        body: 'Code 1234',
      );
      final routed = (await subject.subject_u4(
        'sms',
        outbound,
      ) as Result<Message, AppFailure>).valueOrNull!;
      expect(routed.id, 'msg-sms-0');
      expect(firstTransport.sent, isEmpty);
      expect(secondTransport.sent.single.id, 'msg-sms-0');

      final noTransport = await subject.subject_u4(
        'push',
        outbound,
      ) as Result<Message, AppFailure>;
      expect(noTransport.isErr, isTrue);
      expect(noTransport.errorOrNull!.code, 'no_transport');
    });
  });
}
