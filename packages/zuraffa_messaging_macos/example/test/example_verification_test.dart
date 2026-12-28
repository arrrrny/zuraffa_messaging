// ignore_for_file: avoid_print

// Headless deterministic offline verification for zuraffa_messaging_macos
// (REQ-08) using TestDefaultBinaryMessengerBinding.
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging_macos/zuraffa_messaging_macos.dart';
import 'package:zuraffa_messaging_macos_example/main.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final channel = MethodChannel(MessagingChannelContract.shared.channelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() async {
    messenger.setMockMethodCallHandler(channel, null);
    await ZuraffaMessagingPlatform.resetForTesting();
  });

  testWidgets('REQ-08: macOS contract parity & mocked channel round-trip', (
    tester,
  ) async {
    const kit = MacosMessagingContract();
    expect(kit.platform, 'macos');
    expect(kit.nativePlugin, 'ZuraffaMessagingPlugin');
    expect(kit.contract, same(MessagingChannelContract.shared));

    ZuraffaMessagingMacos.registerWith();
    final platform = ZuraffaMessagingPlatform.instance;
    expect(platform, isA<ZuraffaMessagingMacos>());

    final recorded = <String>[];
    final sent = <Map<String, Object?>>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      recorded.add(call.method);
      switch (call.method) {
        case 'send':
          final args = call.arguments as Map<Object?, Object?>;
          final record = <String, Object?>{
            'id': 'msg-${args['channel']}-0',
            'senderId': '${args['senderId']}',
            'recipientId': '${args['recipientId']}',
            'subject': '${args['subject'] ?? ''}',
            'body': '${args['body']}',
            'sentAt': 1700000000000,
            'state': 'sent',
          };
          sent.add(record);
          return record;
        case 'sent':
          return sent;
        case 'acknowledge':
          return true;
        case 'reset':
          sent.clear();
          return null;
        default:
          throw PlatformException(
            code: 'undeliverable',
            message: 'blocked recipient',
          );
      }
    });

    final sendReply = await platform.invoke('send', const {
      'channel': 'push',
      'senderId': 'app',
      'recipientId': 'device-macos-1',
      'subject': '',
      'body': 'hello macos',
      'metadata': <String, Object?>{},
    });
    expect(sendReply, isA<Map<Object?, Object?>>());
    expect((sendReply! as Map)['id'], 'msg-push-0');

    final sentReply = await platform.invoke('sent', null);
    expect(sentReply, hasLength(1));

    final ackReply = await platform.invoke('acknowledge', const {
      'messageId': 'msg-push-0',
    });
    expect(ackReply, isTrue);

    await expectLater(
      platform.invoke('blockRecipient', const {'recipient': 'x'}),
      throwsA(
        isA<ZuraffaMessagingPlatformFailure>()
            .having((f) => f.code, 'code', 'undeliverable')
            .having((f) => f.cause, 'cause', isA<PlatformException>()),
      ),
    );

    messenger.setMockMethodCallHandler(channel, null);
    await expectLater(
      platform.invoke('sent', null),
      throwsA(
        isA<ZuraffaMessagingPlatformFailure>()
            .having((f) => f.code, 'code', 'platform')
            .having((f) => f.cause, 'cause', isA<MissingPluginException>()),
      ),
    );

    await tester.pumpWidget(const ZuraffaMessagingMacosExampleApp());
    expect(find.text('Platform: macos'), findsOneWidget);
    expect(recorded, ['send', 'sent', 'acknowledge', 'blockRecipient']);

    print('[PASS] REQ-08 (macOS): macOS Adapter Offline Verification');
    print('ALL CHECKS PASSED');
  });
}
