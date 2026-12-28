// ignore_for_file: avoid_print

// Headless deterministic offline verification for zuraffa_messaging_android
// (REQ-07) using TestDefaultBinaryMessengerBinding.
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_messaging_android/zuraffa_messaging_android.dart';
import 'package:zuraffa_messaging_android_example/main.dart';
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

  testWidgets('REQ-07: Android contract parity & mocked channel round-trip', (
    tester,
  ) async {
    const kit = AndroidMessagingContract();
    expect(kit.platform, 'android');
    expect(kit.nativePlugin, 'ZuraffaMessagingPlugin');
    expect(kit.contract, same(MessagingChannelContract.shared));

    ZuraffaMessagingAndroid.registerWith();
    final platform = ZuraffaMessagingPlatform.instance;
    expect(platform, isA<ZuraffaMessagingAndroid>());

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
      'channel': 'sms',
      'senderId': 'app',
      'recipientId': '+15550001111',
      'subject': '',
      'body': 'hello android',
      'metadata': <String, Object?>{},
    });
    expect(sendReply, isA<Map<Object?, Object?>>());
    expect((sendReply! as Map)['id'], 'msg-sms-0');

    final sentReply = await platform.invoke('sent', null);
    expect(sentReply, hasLength(1));

    final ackReply = await platform.invoke('acknowledge', const {
      'messageId': 'msg-sms-0',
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

    await tester.pumpWidget(const ZuraffaMessagingAndroidExampleApp());
    expect(find.text('Platform: android'), findsOneWidget);
    expect(recorded, ['send', 'sent', 'acknowledge', 'blockRecipient']);

    print('[PASS] REQ-07: Android Adapter Offline Verification');
    print('ALL CHECKS PASSED');
  });

  test('REQ-07: unmocked channel maps MissingPluginException to a platform failure', () async {
    // Plain test (real async zone): an unmocked method-channel invoke completes
    // with MissingPluginException here. Inside a testWidgets fake-async zone the
    // same invoke never completes and hangs the suite, so the unmocked mapping
    // is asserted here instead of in the testWidgets above.
    messenger.setMockMethodCallHandler(
      channel,
      null,
    ); // ensure unmocked (tearDown clears between tests)
    ZuraffaMessagingAndroid.registerWith();
    final platform = ZuraffaMessagingPlatform.instance;
    await expectLater(
      platform.invoke('sent', null),
      throwsA(
        isA<ZuraffaMessagingPlatformFailure>()
            .having((f) => f.code, 'code', 'platform')
            .having((f) => f.cause, 'cause', isA<MissingPluginException>()),
      ),
    );
  });
}
