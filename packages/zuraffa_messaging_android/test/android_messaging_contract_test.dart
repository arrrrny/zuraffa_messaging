import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging_android/zuraffa_messaging_android.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final channel = MethodChannel(MessagingChannelContract.shared.channelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('AndroidMessagingContract pins the shared channel contract', () {
    const kit = AndroidMessagingContract();

    expect(kit.platform, 'android');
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
    'ZuraffaMessagingAndroid.registerWith installs the platform implementation',
    () {
      ZuraffaMessagingAndroid.registerWith();
      expect(ZuraffaMessagingPlatform.instance, isA<ZuraffaMessagingAndroid>());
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
      ZuraffaMessagingAndroid().invoke('send', const <String, Object?>{}),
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
      ZuraffaMessagingAndroid().invoke('send', const <String, Object?>{}),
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
