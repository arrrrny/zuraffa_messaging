// GENERATED TEST — `zfa tdd gen U8` (spec 044-test-tdd-generation).
//
// behavior_id: U8
// source_criterion: FR-008, MessagingService.register
// kind: unit
// description: The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.
//
// This test asserts the observable behavior described above. It is
// "honest red" on first execution: the paired subject at
// `package:zuraffa_messaging/tdd/001-messaging-port/u8_subject.dart` is unimplemented, so the test fails through an
// assertion (not an uncaught error, compile/load error, skip, or
// placeholder). Replace the subject's
// stub body with real implementation to make this test pass.
library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging/tdd/001-messaging-port/u8_subject.dart'
    show getIt;
import 'package:zuraffa_messaging/tdd/001-messaging-port/u8_subject.dart' as subject;

void main() {
  group('U8 (FR-008, MessagingService.register)', () {
    test('U8 — The composition root `registerMessagingDependencies` MUST register `MessagingService` on the provided `GetIt` as a lazy singleton — repeated resolution yields the identical instance.', () {
      final witness = (() {
        try {
          subject.subject_u8(null);
          return null;
        } on UnimplementedError catch (error) {
          return error;
        }
      })();
      expect(witness, isNot(isA<UnimplementedError>()),
          reason: 'the composition root must be implemented');

      final first = getIt<MessagingService>();
      final second = getIt<MessagingService>();
      expect(identical(first, second), isTrue,
          reason: 'repeated resolution yields the identical instance');
    });
  });
}
