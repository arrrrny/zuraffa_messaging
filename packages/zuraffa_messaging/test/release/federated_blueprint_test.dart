// The federated blueprint, pinned so it cannot regress: the launch CI calls
// the shared gates by SHA, the workspace stays lockstep and endorsed, and the
// coverage floor never drops below the adopted measurement.
library;

import 'dart:io';

import 'package:test/test.dart';

const String _workspaceVersion = '8.0.0-dev.72';
const List<String> _platforms = ['android', 'ios', 'macos'];

/// The line-coverage percentage adopted from the ubuntu-latest measurement.
const double _adoptedCoverageFloor = 86.7;

/// The workspace root: the nearest ancestor whose pubspec declares a
/// `workspace:` key, so the suite runs from any directory of the repository.
String _resolveRoot() {
  var directory = Directory.current.absolute;
  while (true) {
    final pubspec = File('${directory.path}/pubspec.yaml');
    if (pubspec.existsSync() &&
        pubspec.readAsStringSync().contains(
          RegExp(r'^workspace:', multiLine: true),
        )) {
      return directory.path;
    }
    final parent = directory.parent;
    if (parent.path == directory.path) {
      throw StateError('no workspace root above ${Directory.current.path}');
    }
    directory = parent;
  }
}

final String _root = _resolveRoot();

String _read(String relative) => File('$_root/$relative').readAsStringSync();

/// The app-facing and member pubspecs, by package directory name.
Map<String, String> _pubspecs() {
  final directory = Directory('$_root/packages');
  return {
    for (final entry in directory.listSync().whereType<Directory>())
      entry.uri.pathSegments.where((segment) => segment.isNotEmpty).last: File(
        '${entry.path}/pubspec.yaml',
      ).readAsStringSync(),
  };
}

void main() {
  group('launch CI is the hardened caller set', () {
    final ci = _read('.github/workflows/ci.yml');

    test('ci.yml calls the shared federated gate by SHA', () {
      expect(
        ci,
        matches(
          RegExp(
            r'arrrrny/zuraffa_ci/\.github/workflows/'
            r'reusable-federated-plugin\.yml@[0-9a-f]{40}',
          ),
        ),
      );
    });

    test('ci.yml is least-privilege and every action is SHA-pinned', () {
      expect(ci, contains('permissions:'));
      expect(ci, contains('contents: read'));
      final uses = RegExp(r'uses:\s*([^\s#]+)')
          .allMatches(ci)
          .map((match) => match.group(1)!)
          .toList();
      expect(uses, isNotEmpty);
      for (final action in uses) {
        expect(
          action,
          matches(RegExp(r'@[0-9a-f]{40}$')),
          reason: '$action must be pinned to a commit',
        );
      }
    });

    test('mutation.yml wires the shared mutation gate in diff mode', () {
      final mutation = _read('.github/workflows/mutation.yml');
      expect(
        mutation,
        matches(
          RegExp(
            r'arrrrny/zuraffa_mutation_gate/\.github/workflows/'
            r'reusable-mutation\.yml@[0-9a-f]{40}',
          ),
        ),
      );
      expect(mutation, contains('mode: diff'));
      // The diff scope is the explicit complete manifest (mutation-scope.xml),
      // not the auto workspace sweep that over-included every source (#20).
      expect(mutation, contains('auto-scope: false'));
      expect(mutation, contains('auto-workspace: false'));
      expect(mutation, contains('scope: mutation-scope.xml'));
    });

    test('the local gate adapter exists', () {
      expect(File('$_root/scripts/local_ci.sh').existsSync(), isTrue);
    });
  });

  group('the federated workspace stays one blueprint', () {
    final pubspecs = _pubspecs();
    final app = pubspecs['zuraffa_messaging']!;

    test('every member is in version lockstep with the app-facing package', () {
      for (final MapEntry(key: name, value: pubspec) in pubspecs.entries) {
        expect(
          pubspec,
          contains('version: $_workspaceVersion'),
          reason: '$name drifted from $_workspaceVersion',
        );
      }
      final example = File(
        '$_root/packages/zuraffa_messaging/example/pubspec.yaml',
      ).readAsStringSync();
      expect(example, contains('version: $_workspaceVersion'));
    });

    test('the app-facing package endorses every platform implementation', () {
      for (final platform in _platforms) {
        expect(
          app,
          contains('default_package: zuraffa_messaging_$platform'),
          reason: '$platform is not endorsed',
        );
        expect(
          pubspecs,
          contains('zuraffa_messaging_$platform'),
          reason: 'the $platform implementation package is missing',
        );
      }
    });

    test('the platform interface depends on zuraffa_core only', () {
      final interface = pubspecs['zuraffa_messaging_platform_interface']!;
      final dependencies = interface
          .split('\ndev_dependencies:')
          .first
          .split('\ndependencies:')
          .last;
      final names = RegExp(
        r'^  ([a-z_]+):',
        multiLine: true,
      ).allMatches(dependencies).map((match) => match.group(1)!).toList();
      expect(names, ['zuraffa_core']);
    });

    test('the zorphy floor tracks the kernel', () {
      expect(app, contains('zorphy_annotation: ^3.11.8'));
      expect(app, contains('zorphy: ^3.11.8'));
    });
  });

  test('the coverage floor never drops below the adopted measurement', () {
    final floor = _read('coverage-floor.txt')
        .split('\n')
        .where((line) => line.trim().isNotEmpty && !line.startsWith('#'))
        .last
        .trim();
    final value = double.parse(floor.split(' ').last);
    expect(value, greaterThanOrEqualTo(_adoptedCoverageFloor));
  });
}
