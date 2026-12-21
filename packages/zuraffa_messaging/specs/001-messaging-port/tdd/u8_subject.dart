// GENERATED STUB — `zfa tdd gen U8` (spec 044-test-tdd-generation).
//
// behavior_id: U8
// source_criterion: FR-008, MessagingModule
// description: The composition root `MessagingModule` MUST expose the messaging stack as a `ZfaModule` descriptor (id, descriptor registration, start/stop lifecycle) instead of a `GetIt` service-locator registration.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:zuraffa_core/durable.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_messaging/zuraffa_messaging.dart';

final MessagingModule module = MessagingModule();

void subject_u8(Object? messagetransport) {
  if (messagetransport is MessageTransport) {
    module.service.register(messagetransport, ZfaContext.root());
  }
}

ZfaTypeRegistry registryOf() {
  final registry = ZfaTypeRegistry();
  module.registerDescriptors(registry);
  return registry;
}

Future<Result<void, AppFailure>> startModule() =>
    module.start(ZfaContext.root());
