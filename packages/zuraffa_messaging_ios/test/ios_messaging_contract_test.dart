import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging_ios/zuraffa_messaging_ios.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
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
}
