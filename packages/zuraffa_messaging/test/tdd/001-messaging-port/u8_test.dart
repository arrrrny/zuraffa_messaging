// GENERATED TEST — `zfa tdd gen U8` (spec 044-test-tdd-generation).
//
// behavior_id: U8
// source_criterion: FR-008, MessagingModule
// kind: unit
// description: The composition root `MessagingModule` MUST expose the messaging stack as a `ZfaModule` descriptor (id, descriptor registration, start/stop lifecycle) instead of a `GetIt` service-locator registration.
//
// This test asserts the observable behavior described above.

library;

import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

import '../../../specs/001-messaging-port/tdd/u8_subject.dart' as subject;

void main() {
  group('U8 (FR-008, MessagingModule)', () {
    test('U8 — The composition root `MessagingModule` MUST expose the messaging stack as a `ZfaModule` descriptor (id, descriptor registration, start/stop lifecycle) instead of a `GetIt` service-locator registration.', () async {
      subject.subject_u8(InMemoryTransport('sms'));
      expect(
        subject.module.service.channels(ZfaContext.root()).valueOrNull,
        contains('sms'),
      );
      expect(subject.module.id, 'zuraffa_messaging');

      final registry = subject.registryOf();
      expect(
        registry.contains(Message.descriptor.typeName),
        isTrue,
        reason: 'the Message descriptor is registered before storage',
      );

      final started = await subject.startModule();
      expect(started.isOk, isTrue);
      expect(subject.module.isStarted, isTrue);

      await subject.module.stop();
      await subject.module.stop();
      expect(
        subject.module.service.channels(ZfaContext.root()).valueOrNull,
        isEmpty,
        reason: 'stop is idempotent and releases the transports once',
      );
    });
  });
}
