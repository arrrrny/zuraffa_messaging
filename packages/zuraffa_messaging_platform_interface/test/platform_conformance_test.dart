// The kernel's platform conformance suite over the messaging platform
// contract: registerWith() binds a port, a cancelled context answers a typed
// cancellation, every platform error maps to its declared failure code, and
// module teardown is idempotent and leaks no timer (zuraffa_core#362).
library;

import 'dart:async';

import 'package:test/test.dart';
import 'package:zuraffa_core/durable.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_messaging_platform_interface/testing.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
  const harness = ZfaConformanceHarness(
    group: group,
    test: test,
    expectEqual: expect,
    fail: fail,
    addTearDown: addTearDown,
  );

  const ZfaPlatformConformanceSuite(
    harness: harness,
    subject: _MessagingPlatformSubject(),
  ).run();
}

/// The messaging platform as the conformance suite drives it: the fake
/// implementation, a module owning its teardown, and the error shapes the
/// native boundary can raise.
final class _MessagingPlatformSubject implements ZfaPlatformConformanceSubject {
  const _MessagingPlatformSubject();

  static final FakeZuraffaMessagingPlatform _platform =
      FakeZuraffaMessagingPlatform();

  @override
  String get name => 'zuraffa_messaging_platform_interface';

  @override
  ZfaModule get module => _PlatformModule(_platform);

  @override
  ZfaContext liveContext() => ZfaContext.root();

  @override
  ZfaContext cancelledContext() =>
      ZfaContext.root(cancellation: CancellationToken()..cancel());

  @override
  Future<Result<Object?, AppFailure>> invoke(ZfaContext context) async {
    final abort = context.abortFailure;
    if (abort != null) return Err(abort);
    return Ok(await _platform.invoke('sent', null));
  }

  @override
  Map<Object, String> get platformErrors => <Object, String>{
    StateError('native bridge failed'): zfaPlatformNativeErrorCode,
    AppFailure.unexpected(message: 'typed', code: 'typed_code'): 'typed_code',
  };

  @override
  ZfaPlatformPort? registerWith() {
    ZuraffaMessagingPlatform.instance = _platform;
    return ZuraffaMessagingPlatform.instance;
  }

  @override
  int get liveResourceCount => 0;
}

/// The module whose teardown the suite drives: it owns the platform's
/// dispose, so a leaked resource would be attributed here.
final class _PlatformModule extends ZfaModule {
  const _PlatformModule(this.platform);

  final ZuraffaMessagingPlatform platform;

  @override
  String get id => 'zuraffa_messaging_platform_interface_test';

  @override
  Future<void> stop() => platform.dispose();
}
