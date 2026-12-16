import 'package:hooksman/hooksman.dart';

/// Runs the pure-Dart workspace suite before a push.
///
/// Each suite runs from its own package directory (mirrors CI): the TDD
/// subjects read sibling packages through package-relative paths, and the
/// workspace root would also pick up the example's unresolved tests.
///
/// The Flutter adapter suites need a Flutter runner and are the launch CI's
/// job, not a pre-push gate.
Hook main() {
  return PrePushHook(
    tasks: [
      ShellTask.always(
        name: 'Pure-Dart workspace suite',
        commands: (_) => [
          '(cd packages/zuraffa_messaging && dart test -j 2)',
          '(cd packages/zuraffa_messaging_platform_interface && dart test -j 2)',
        ],
      ),
    ],
  );
}
