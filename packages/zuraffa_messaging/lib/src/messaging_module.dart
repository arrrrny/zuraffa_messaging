import 'package:zuraffa_core/durable.dart';
import 'package:zuraffa_core/runtime.dart';

import 'domain/entities/message/message.dart';
import 'messaging_service.dart';

/// The messaging composition unit for the v8 kernel.
///
/// It replaces the v7 `GetIt` registration: the app composes a
/// [MessagingModule] (with its [MessagingService] and transports) into its
/// bootstrap, and the kernel drives the three phases. The module is a
/// descriptor, never a service locator.
class MessagingModule extends ZfaModule {
  /// Creates the module over [service] (a fresh one when omitted).
  MessagingModule({MessagingService? service})
    : service = service ?? MessagingService();

  /// The facade this module owns.
  final MessagingService service;

  bool _started = false;
  bool _stopped = false;
  ZfaContext? _context;

  @override
  String get id => 'zuraffa_messaging';

  @override
  Set<String> get dependsOn => const <String>{};

  /// Phase 1: the [Message] entity descriptor, so a recovered record's type
  /// is known before the store is constructed.
  @override
  void registerDescriptors(ZfaTypeRegistry registry) {
    registry.register(Message.descriptor);
  }

  /// Phase 2: nothing cross-cutting to contribute yet — the messaging port
  /// owns no store adapter, failure classifier, or reaction.
  @override
  void configure(ZfaBootstrapBuilder builder) {}

  /// Phase 3: the facade is ready once the kernel reaches start.
  @override
  Future<Result<void, AppFailure>> start(ZfaContext context) async {
    _started = true;
    _context = context;
    return const Ok<void, AppFailure>(null);
  }

  /// Reverse-order teardown of what this module owns; idempotent and safe
  /// after a partial [start].
  ///
  /// The installed `ZuraffaMessagingPlatform` is app-global (an adapter's
  /// `registerWith()` installs it), so its teardown belongs to the app that
  /// installed it, not to this module.
  @override
  Future<void> stop() async {
    if (_stopped) return;
    _stopped = true;
    service.dispose(_context ?? ZfaContext.root());
  }

  /// Whether [start] has run.
  bool get isStarted => _started;
}
