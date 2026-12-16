import 'package:hooksman/hooksman.dart';

/// Formats and analyzes the Dart files a commit touches.
///
/// Generated files are skipped: they are regenerated, never hand-edited.
Hook main() {
  return PreCommitHook(
    tasks: [
      ShellTask(
        name: 'Format & analyze',
        include: [Glob('**.dart')],
        exclude: [
          Glob('**.g.dart'),
          Glob('**.zorphy.dart'),
          Glob('**.zfa.dart'),
        ],
        commands: (filePaths) => [
          'dart format ${filePaths.join(' ')}',
          'dart analyze ${filePaths.join(' ')}',
        ],
      ),
      ShellTask.always(
        name: 'Workspace verification',
        commands: (_) => ['zfa plugin verify'],
      ),
    ],
  );
}
