import 'package:test/test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging_platform_interface/testing.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
  tearDown(ZuraffaMessagingPlatform.resetForTesting);

  test('PlatformMessagingBridge forwards to the registered platform', () async {
    final fake = FakeZuraffaMessagingPlatform()
      ..onInvoke = (method, arguments) => {'echo': method};
    ZuraffaMessagingPlatform.instance = fake;

    const bridge = PlatformMessagingBridge();
    final reply = await bridge.invoke('send', {'channel': 'sms'});

    expect(reply, {'echo': 'send'});
    expect(fake.invocations.single.method, 'send');
    expect(fake.invocations.single.arguments, {'channel': 'sms'});
  });

  test('PlatformMessagingBridge maps the platform failure onto the bridge exception', () async {
    ZuraffaMessagingPlatform.instance = _ThrowingPlatform();

    const bridge = PlatformMessagingBridge();
    await expectLater(
      bridge.invoke('send', null),
      throwsA(
        isA<MessagingBridgeException>()
            .having((error) => error.code, 'code', 'undeliverable')
            .having((error) => error.message, 'message', 'no route'),
      ),
    );
  });
}

final class _ThrowingPlatform extends ZuraffaMessagingPlatform {
  @override
  Future<Object?> invoke(String method, Object? arguments) async {
    throw const ZuraffaMessagingPlatformFailure(
      code: 'undeliverable',
      message: 'no route',
    );
  }
}
