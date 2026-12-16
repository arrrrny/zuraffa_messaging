/// The conformance kit every zuraffa_messaging platform implementation runs:
/// a recording fake and the contract checks.
library;

import 'src/messaging_channel_contract.dart';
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
///
/// [probeMethod] must be a method declared by
/// [MessagingChannelContract.shared] (it defaults to `sent`), so a real
/// adapter forwards the probe to its native plugin instead of a method no
/// implementation serves.
Future<void> runZuraffaMessagingPlatformConformance(
  ZuraffaMessagingPlatform platform, {
  String probeMethod = 'sent',
  Object? probeArguments,
}) async {
  assert(
    MessagingChannelContract.shared.methods.contains(probeMethod),
    'probeMethod "$probeMethod" is not declared by '
    'MessagingChannelContract.shared',
  );
  await platform.invoke(probeMethod, probeArguments);
  await platform.dispose();
  await platform.dispose();
}
