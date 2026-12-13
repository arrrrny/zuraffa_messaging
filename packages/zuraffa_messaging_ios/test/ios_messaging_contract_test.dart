import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging_ios/zuraffa_messaging_ios.dart';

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
}
