import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';
import 'package:zuraffa_messaging_android/zuraffa_messaging_android.dart';

void main() {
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
}
