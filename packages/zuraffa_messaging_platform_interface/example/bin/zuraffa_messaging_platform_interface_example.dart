// ignore_for_file: avoid_print

// Pure-Dart self-verifying example for zuraffa_messaging_platform_interface
// (REQ-05) and its testing.dart conformance kit (REQ-06).
library;

import 'package:zuraffa_messaging_platform_interface/testing.dart';
import 'package:zuraffa_messaging_platform_interface/zuraffa_messaging_platform_interface.dart';

void _expect(bool condition, String message) {
  if (!condition) {
    throw StateError('Assertion failed: $message');
  }
}

Future<void> main() async {
  try {
    await _verifyReq05ContractAndFailureMapper();
    await _verifyReq06ConformanceKit();
    print('ALL CHECKS PASSED');
  } finally {
    await ZuraffaMessagingPlatform.resetForTesting();
  }
}

Future<void> _verifyReq05ContractAndFailureMapper() async {
  const contract = MessagingChannelContract.shared;
  _expect(contract.channelName.isNotEmpty, 'channelName must be non-empty');
  _expect(
    contract.channelName == 'plugins.zuraffa.dev/messaging',
    'unexpected channelName: ${contract.channelName}',
  );
  _expect(contract.contractVersion == '1.0.0', 'contractVersion must be 1.0.0');
  _expect(
    contract.methods.length == 5 &&
        contract.methods.contains('send') &&
        contract.methods.contains('acknowledge') &&
        contract.methods.contains('blockRecipient') &&
        contract.methods.contains('sent') &&
        contract.methods.contains('reset'),
    'unexpected methods: ${contract.methods}',
  );
  _expect(
    contract.errorCodes.contains('undeliverable'),
    'errorCodes must include undeliverable',
  );
  _expect(
    contract.recordFields.length == 7 &&
        contract.recordFields.contains('state'),
    'unexpected recordFields: ${contract.recordFields}',
  );
  _expect(
    MessagingChannelContract.sendArgumentKeys.contains('metadata'),
    'sendArgumentKeys must include metadata',
  );

  // Unimplemented default throws UnimplementedError.
  var threwUnimplemented = false;
  try {
    await ZuraffaMessagingPlatform.instance.invoke('send', null);
  } on UnimplementedError {
    threwUnimplemented = true;
  }
  _expect(threwUnimplemented, 'default platform must throw UnimplementedError');

  // Token verification rejects classes that implement instead of extend.
  var threwAssertion = false;
  try {
    ZuraffaMessagingPlatform.instance = _ImpostorPlatform();
  } on AssertionError {
    threwAssertion = true;
  }
  _expect(threwAssertion, 'token verification must reject impostor');

  // Failure value object and mapper preserve message, cause, and stackTrace.
  const direct = ZuraffaMessagingPlatformFailure(
    code: 'undeliverable',
    message: 'blocked recipient',
  );
  _expect(direct.code == 'undeliverable', 'direct code mismatch');
  _expect(direct.toString().contains('undeliverable'), 'toString missing code');

  final cause = StateError('native channel boom');
  final stack = StackTrace.current;
  final mapped = ZuraffaMessagingPlatformFailureMapper.map(cause, stack);
  _expect(mapped.code == 'platform', 'mapped code must be platform');
  _expect(
    mapped.message.contains('native channel boom'),
    'mapped message must preserve diagnostic detail',
  );
  _expect(identical(mapped.cause, cause), 'mapped cause must be preserved');
  _expect(
    identical(mapped.stackTrace, stack),
    'mapped stackTrace must be preserved',
  );

  print('[PASS] REQ-05: Channel Contract & Failure Mapper');
}

Future<void> _verifyReq06ConformanceKit() async {
  final fake = FakeZuraffaMessagingPlatform()
    ..onInvoke = (method, arguments) => <Object?>[];
  ZuraffaMessagingPlatform.instance = fake;

  final reply = await ZuraffaMessagingPlatform.instance.invoke('sent', null);
  _expect(reply is List, 'fake should replay scripted reply');
  _expect(fake.invocations.length == 1, 'fake should record invocation');

  final conformanceFake = FakeZuraffaMessagingPlatform();
  await runZuraffaMessagingPlatformConformance(conformanceFake);
  _expect(
    conformanceFake.disposeCount == 2,
    'conformance must call dispose twice for idempotence',
  );
  _expect(
    MessagingChannelContract.shared.methods.contains(
      conformanceFake.invocations.single.method,
    ),
    'conformance probeMethod must belong to MessagingChannelContract.shared',
  );

  // Confirm conformance rejects undeclared probe methods (assert enabled).
  final assertsEnabled = () {
    var enabled = false;
    assert(() {
      enabled = true;
      return true;
    }());
    return enabled;
  }();
  if (assertsEnabled) {
    var rejected = false;
    try {
      await runZuraffaMessagingPlatformConformance(
        FakeZuraffaMessagingPlatform(),
        probeMethod: 'undeclared_method',
      );
    } on AssertionError {
      rejected = true;
    }
    _expect(rejected, 'conformance must reject undeclared probeMethod');
  }

  print('[PASS] REQ-06: Conformance Kit (testing.dart)');
}

final class _ImpostorPlatform implements ZuraffaMessagingPlatform {
  @override
  Future<Object?> invoke(String method, Object? arguments) async => null;

  @override
  Future<void> dispose() async {}
}
