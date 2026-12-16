/// The conformance kit every zuraffa_messaging platform implementation runs:
/// a recording fake and the contract checks.
library;

import 'src/zuraffa_messaging_platform.dart';

/// A recording [ZuraffaMessagingPlatform] for tests and conformance runs.
///
/// Every invocation is kept in [invocations] with its arguments, the scripted
/// [onInvoke] decides the reply, and [disposeCount] proves the idempotent
/// teardown.
final class FakeZuraffaMessagingPlatform extends ZuraffaMessagingPlatform {
  /// The (method, arguments) pairs invoked so far, in order.
  final List<({String method, Object? arguments})> invocations = [];

  /// The scripted reply; `null` answers `null`.
  Object? Function(String method, Object? arguments)? onInvoke;

  /// How many times [dispose] ran.
  int disposeCount = 0;

  @override
  Future<Object?> invoke(String method, Object? arguments) async {
    invocations.add((method: method, arguments: arguments));
    return onInvoke?.call(method, arguments);
  }

  @override
  Future<void> dispose() async {
    disposeCount++;
  }
}

/// Runs the contract checks an implementation must survive: an invocation
/// round-trip and an idempotent teardown.
Future<void> runZuraffaMessagingPlatformConformance(
  ZuraffaMessagingPlatform platform,
) async {
  await platform.invoke('conformance', const <String, Object?>{'probe': true});
  await platform.dispose();
  await platform.dispose();
}
