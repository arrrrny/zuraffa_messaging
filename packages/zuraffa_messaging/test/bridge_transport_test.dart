import 'package:test/test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

/// A bridge that fails every call with a scripted throwable.
class _FailingBridge implements MessagingBridge {
  _FailingBridge(this.throwable);

  final Object throwable;

  @override
  Future<Object?> invoke(String method, Object? arguments) async =>
      throw throwable;
}

void main() {
  BridgeTransport _transport(Object throwable) =>
      BridgeTransport('sms', _FailingBridge(throwable));

  test('BridgeTransport maps a non-bridge Exception to Err(AppFailure)', () async {
    final result = await _transport(Exception('boom')).reset();
    expect(result.isErr, isTrue);
    expect(result.errorOrNull, isA<AppFailure>());
  });

  test('BridgeTransport lets an Error propagate instead of swallowing it into Err',
      () async {
    final transport = _transport(StateError('native crash'));
    await expectLater(transport.reset(), throwsA(isA<StateError>()));
  });

  test('BridgeTransport still maps MessagingBridgeException codes to typed failures',
      () async {
    final result = await _transport(
      const MessagingBridgeException('undeliverable', 'no route'),
    ).reset();
    expect(result.isErr, isTrue);
    expect(result.errorOrNull, isA<AppFailure>());
  });
}