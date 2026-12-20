import 'package:zuraffa_core/runtime.dart';

/// The federated platform contract of `zuraffa_messaging`: the seam every
/// native implementation (`_android`, `_ios`, `_macos`) extends and binds
/// through `registerWith()`.
///
/// It is token-verified: an implementation must extend this class (never
/// `implements` it), so the app always talks to a platform that provably
/// extends the contract. Methods, arguments and replies are the versioned
/// shapes of [MessagingChannelContract].
///
/// The lifecycle mirrors the Layer 1 platform-port contract of
/// `zuraffa_core` (`ZfaPlatformPort`): [dispose] releases the native
/// resources, is idempotent, and must not throw.
abstract class ZuraffaMessagingPlatform implements ZfaPlatformPort {
  ZuraffaMessagingPlatform() : _instanceToken = _token;

  static final Object _token = Object();

  /// The construction token: only a subclass that ran this constructor (an
  /// `extends`, never an `implements`) carries it.
  final Object _instanceToken;

  /// The resettable slot of `zuraffa_core` (the Layer 1 platform-port seam,
  /// zuraffa_core#362): one typed slot, a lazy factory, and the lifecycle
  /// operations tests and profile switches need.
  static final ZfaPlatformPortRegistry<ZuraffaMessagingPlatform> _registry =
      ZfaPlatformPortRegistry<ZuraffaMessagingPlatform>(
        _UnimplementedZuraffaMessagingPlatform.new,
      );

  /// The installed implementation; the unimplemented one until a platform
  /// package calls its `registerWith()`.
  static ZuraffaMessagingPlatform get instance => _registry.port;

  /// Installs [instance] after proving it extends this contract.
  static set instance(ZuraffaMessagingPlatform instance) {
    if (!_extendsContract(instance)) {
      throw AssertionError(
        'ZuraffaMessagingPlatform must be extended, never implemented.',
      );
    }
    _registry.register(instance);
  }

  /// Whether [instance] ran this class's constructor (so it extends the
  /// contract) instead of merely implementing its interface.
  static bool _extendsContract(ZuraffaMessagingPlatform instance) {
    try {
      return instance._instanceToken == _token;
    } on NoSuchMethodError {
      return false;
    }
  }

  /// Disposes the installed platform and forgets it, so the next read starts
  /// from a fresh unimplemented one (the registry's test hook).
  static Future<void> resetForTesting() => _registry.resetForTesting();

  /// Invokes [method] on the native platform with [arguments].
  ///
  /// Returns the platform reply (`Object?` because the contract's methods
  /// answer maps, bools and lists). Native failures are thrown as
  /// [ZuraffaMessagingPlatformFailure].
  Future<Object?> invoke(String method, Object? arguments) {
    throw UnimplementedError('$method has not been implemented.');
  }

  /// Releases every native resource this platform holds.
  ///
  /// Idempotent, and must not throw: a module teardown and a test teardown
  /// both call it.
  @override
  Future<void> dispose() async {}
}

class _UnimplementedZuraffaMessagingPlatform extends ZuraffaMessagingPlatform {}

/// A native failure crossing the platform boundary.
///
/// [code] is one of [MessagingChannelContract.errorCodes] when the native
/// side declared it; [message] carries the native detail verbatim; [cause]
/// keeps the original error for diagnosis and [stackTrace] its stack.
final class ZuraffaMessagingPlatformFailure implements Exception {
  const ZuraffaMessagingPlatformFailure({
    required this.code,
    required this.message,
    this.cause,
    this.stackTrace,
  });

  final String code;

  final String message;

  final Object? cause;

  /// The stack trace of [cause], when it was captured.
  final StackTrace? stackTrace;

  @override
  String toString() => 'ZuraffaMessagingPlatformFailure($code): $message';
}

/// Maps an arbitrary platform error onto the typed
/// [ZuraffaMessagingPlatformFailure] vocabulary.
abstract final class ZuraffaMessagingPlatformFailureMapper {
  /// Wraps [error] as a `platform` failure, preserving it and its stack.
  static ZuraffaMessagingPlatformFailure map(
    Object error,
    StackTrace stackTrace,
  ) {
    return ZuraffaMessagingPlatformFailure(
      code: 'platform',
      message: '$error',
      cause: error,
      stackTrace: stackTrace,
    );
  }
}
