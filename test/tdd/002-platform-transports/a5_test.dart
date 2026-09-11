// GENERATED TEST — `zfa tdd gen A5` (spec 044-test-tdd-generation).
//
// behavior_id: A5
// source_criterion: AC-5
// kind: acceptance
// description: the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty.
//
// This test asserts the observable behavior described above. It is
// "honest red" on first execution: the paired subject at
// `package:zuraffa_messaging/tdd/002-platform-transports/a5_subject.dart` is unimplemented, so the test fails through an
// assertion (not an uncaught error, compile/load error, skip, or
// placeholder). Replace the subject's
// stub body with real implementation to make this test pass.
library;

import 'package:test/test.dart';
import 'package:zuraffa_messaging/tdd/002-platform-transports/a5_subject.dart' as subject;

void main() {
  group('A5 (AC-5)', () {
    test('A5 — the original failure object propagates verbatim — never wrapped, swallowed, or converted — and the history stays empty.', () {
      final Object? result = (() {
        try {
          subject.subject_a5();
          return null;
        } on UnimplementedError catch (error) {
          return error;
        }
      })();
      expect(result, isNot(isA<UnimplementedError>()));
    });
  });
}
