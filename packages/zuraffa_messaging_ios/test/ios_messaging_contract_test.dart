import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging_ios/zuraffa_messaging_ios.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final channel = MethodChannel(MessagingChannelContract.shared.channelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('IosMessagingContract pins the shared channel contract', () {
    const kit = IosMessagingContract();

    expect(kit.platform, 'ios');
    expect(kit.nativePlugin, 'ZuraffaMessagingPlugin');
    expect(kit.contract, same(MessagingChannelContract.shared));
    expect(kit.contract.channelName, 'plugins.zuraffa.dev/messaging');
    expect(kit.contract.methods, [
      'send',
      'acknowledge',
      'blockRecipient',
      'sent',
      'reset',
    ]);
    expect(kit.contract.errorCodes, ['undeliverable']);
  });

  test(
    'ZuraffaMessagingIos.registerWith installs the platform implementation',
    () {
      ZuraffaMessagingIos.registerWith();
      expect(ZuraffaMessagingPlatform.instance, isA<ZuraffaMessagingIos>());
      ZuraffaMessagingPlatform.resetForTesting();
    },
  );

  test('invoke maps a PlatformException onto the typed failure', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      throw PlatformException(
        code: 'undeliverable',
        message: 'recipient blocked',
      );
    });

    await expectLater(
      ZuraffaMessagingIos().invoke('send', const <String, Object?>{}),
      throwsA(
        isA<ZuraffaMessagingPlatformFailure>()
            .having((failure) => failure.code, 'code', 'undeliverable')
            .having(
              (failure) => failure.message,
              'message',
              'recipient blocked',
            )
            .having(
              (failure) => failure.cause,
              'cause',
              isA<PlatformException>(),
            )
            .having((failure) => failure.stackTrace, 'stackTrace', isNotNull),
      ),
    );
  });

  test('invoke maps every other error through the mapper', () async {
    await expectLater(
      ZuraffaMessagingIos().invoke('send', const <String, Object?>{}),
      throwsA(
        isA<ZuraffaMessagingPlatformFailure>()
            .having((failure) => failure.code, 'code', 'platform')
            .having(
              (failure) => failure.cause,
              'cause',
              isA<MissingPluginException>(),
            )
            .having((failure) => failure.stackTrace, 'stackTrace', isNotNull),
      ),
    );
  });
}
