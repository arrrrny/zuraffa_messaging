// The workspace root carries no library code, but the federated gate runs
// `dart test` in every discovered package, the root included: this suite is
// what keeps that step green while still checking the aggregation it owns.

import 'dart:io';

import 'package:test/test.dart';

void main() {
  test('every workspace member is a resolvable package', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final members = RegExp(
      r'^\s{2}- (packages/\S+)$',
      multiLine: true,
    ).allMatches(pubspec).map((match) => match.group(1)!).toList();
    expect(members, isNotEmpty);
    for (final member in members) {
      expect(
        File('$member/pubspec.yaml').existsSync(),
        isTrue,
        reason: '$member is listed in workspace: but has no pubspec.yaml',
      );
    }
  });
}
