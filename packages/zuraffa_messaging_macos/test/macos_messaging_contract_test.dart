import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging_macos/zuraffa_messaging_macos.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
  test('MacosMessagingContract pins the shared channel contract', () {
    const kit = MacosMessagingContract();

    expect(kit.platform, 'macos');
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
    'ZuraffaMessagingMacos.registerWith installs the platform implementation',
    () {
      ZuraffaMessagingMacos.registerWith();
      expect(ZuraffaMessagingPlatform.instance, isA<ZuraffaMessagingMacos>());
      ZuraffaMessagingPlatform.resetForTesting();
    },
  );
}
