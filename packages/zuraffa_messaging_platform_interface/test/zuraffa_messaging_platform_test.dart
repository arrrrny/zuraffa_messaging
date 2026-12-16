import 'package:test/test.dart';
import 'package:zuraffa_messaging_platform_interface/testing.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void main() {
  tearDown(ZuraffaMessagingPlatform.resetForTesting);

  test('the unimplemented platform throws for an unknown method', () {
    expect(
      () => ZuraffaMessagingPlatform.instance.invoke('send', null),
      throwsUnimplementedError,
    );
  });

  test('a subclass can replace the platform instance', () {
    final fake = FakeZuraffaMessagingPlatform();
    ZuraffaMessagingPlatform.instance = fake;
    expect(ZuraffaMessagingPlatform.instance, same(fake));
  });

  test('a non-extending impostor cannot replace the platform instance', () {
    expect(() {
      ZuraffaMessagingPlatform.instance = _Impostor();
    }, throwsA(isA<AssertionError>()));
  });

  test('the fake records invocations and replays the scripted reply', () async {
    final fake = FakeZuraffaMessagingPlatform()
      ..onInvoke = (method, arguments) => {
        'method': method,
        'arguments': arguments,
      };
    ZuraffaMessagingPlatform.instance = fake;

    final reply = await ZuraffaMessagingPlatform.instance.invoke('send', {
      'channel': 'sms',
    });

    expect(reply, {
      'method': 'send',
      'arguments': {'channel': 'sms'},
    });
    expect(fake.invocations, hasLength(1));
    expect(fake.invocations.single.method, 'send');
    expect(fake.invocations.single.arguments, {'channel': 'sms'});
  });

  test('the fake passes the platform conformance checks', () async {
    final fake = FakeZuraffaMessagingPlatform();
    await runZuraffaMessagingPlatformConformance(fake);
    expect(fake.disposeCount, 2);
  });

  test('the failure mapper preserves the original error as cause', () {
    final error = StateError('boom');
    final failure = ZuraffaMessagingPlatformFailureMapper.map(
      error,
      StackTrace.current,
    );
    expect(failure.code, 'platform');
    expect(failure.message, contains('boom'));
    expect(failure.cause, same(error));
    expect(failure.toString(), contains('platform'));
  });

  test('the shared channel contract pins the native protocol', () {
    const contract = MessagingChannelContract.shared;
    expect(contract.channelName, 'plugins.zuraffa.dev/messaging');
    expect(contract.methods, [
      'send',
      'acknowledge',
      'blockRecipient',
      'sent',
      'reset',
    ]);
    expect(contract.errorCodes, ['undeliverable']);
    expect(contract.contractVersion, '1.0.0');
  });
}

final class _Impostor implements ZuraffaMessagingPlatform {
  @override
  Future<Object?> invoke(String method, Object? arguments) async => null;

  @override
  Future<void> dispose() async {}
}
