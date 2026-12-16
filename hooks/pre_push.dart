import 'package:hooksman/hooksman.dart';

/// Runs the pure-Dart workspace suite before a push.
///
/// The Flutter adapter suites need a Flutter runner and are the launch CI's
/// job, not a pre-push gate.
Hook main() {
  return PrePushHook(
    tasks: [
      ShellTask.always(
        name: 'Pure-Dart workspace suite',
        commands: (_) => [
          'dart test -j 2 packages/zuraffa_messaging packages/zuraffa_messaging_platform_interface',
        ],
      ),
    ],
  );
}
